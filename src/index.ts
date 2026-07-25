interface Env {
  ASSETS: { fetch: (request: Request) => Promise<Response> };
  RESEND_API_KEY?: string;
}

async function sendEmail(
  env: Env,
  to: string,
  subject: string,
  text: string,
  from: string
) {
  if (!env.RESEND_API_KEY) {
    console.log(`[DEV] Email to ${to} — ${subject}\n${text}`);
    return;
  }

  const res = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${env.RESEND_API_KEY}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      from: "Odotz <onboarding@resend.dev>",
      to: [to],
      subject,
      text,
      reply_to: from ? { email: from } : undefined,
    }),
  });

  if (!res.ok) {
    console.error("Email send failed:", await res.text());
  }
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);

    if (request.method === "POST") {
      switch (url.pathname) {
        case "/api/contact": {
          const form = await request.formData();
          await sendEmail(
            env,
            "info@odotz.com",
            "Contact Us Details",
            `Name: ${form.get("name")}\nEmail: ${form.get("email")}\nPhone Number: ${form.get("phonenumber")}\n\n${form.get("message")}`,
            (form.get("email") as string) || ""
          );
          return Response.redirect(`${url.origin}/contact.html`, 303);
        }
        case "/api/channel-partner": {
          const form = await request.formData();
          await sendEmail(
            env,
            "partners@odotz.com",
            "Partner Form Detail",
            `First Name: ${form.get("first_name")}\nLast Name: ${form.get("last_name")}\nEmail: ${form.get("email_address")}\nPhone Number: ${form.get("phone_number")}\nPreferred Location: ${form.get("preferred_location")}\nRetail Area: ${form.get("retail_area")}\nCity: ${form.get("city")}\nState: ${form.get("state")}\nPostal Code: ${form.get("postal_code")}\n\n${form.get("message")}`,
            (form.get("email_address") as string) || ""
          );
          return Response.redirect(`${url.origin}/channelpartner.html`, 303);
        }
        case "/api/feedback": {
          const form = await request.formData();
          await sendEmail(
            env,
            "feedback@odotz.com",
            "Feedback form Details",
            `How would you rate this page? : ${form.get("rate")}\n\nOn a scale of zero to ten, how likely are you to recommend our business to a friend or colleague? : ${form.get("businessrate")}\n\nHow did you first hear about us? : ${form.get("hearabout")}\n\nWere you able to find what you were looking for today? : ${form.get("lookingfor")}`,
            ""
          );
          return Response.redirect(`${url.origin}/feedback.html`, 303);
        }
        default:
          return new Response("Not Found", { status: 404 });
      }
    }

    return env.ASSETS.fetch(request);
  },
};
