
import { Clerk } from "@clerk/clerk-js";

const publishableKey = document.querySelector(
  'meta[name="clerk-publishable-key"]'
)?.content;

if (!publishableKey) {
  throw new Error("Clerk publishable key is missing");
}

const clerkDomain = atob(publishableKey.split("_")[2]).slice(0, -1);

let clerk;
let initialized = false;

async function initializeClerk() {
  if (initialized) return;

  try {
    // Load Clerk UI bundle
    await new Promise((resolve, reject) => {
      if (window.__internal_ClerkUICtor) {
        resolve();
        return;
      }

      const script = document.createElement("script");

      script.src = `https://${clerkDomain}/npm/@clerk/ui@1/dist/ui.browser.js`;
      script.async = true;
      script.crossOrigin = "anonymous";
      script.onload = resolve;
      script.onerror = () =>
        reject(new Error("Failed to load Clerk UI bundle"));

      document.head.appendChild(script);
    });

    // Initialize Clerk with UI components
    clerk = new Clerk(publishableKey);

    await clerk.load({
      ui: {
        ClerkUI: window.__internal_ClerkUICtor
      }
    });

    const signInElement = document.getElementById("clerk-sign-in");
    const userButtonElement = document.getElementById("clerk-user-button");

    if (clerk.isSignedIn && userButtonElement) {
      clerk.mountUserButton(userButtonElement);
    } else if (!clerk.isSignedIn && signInElement) {
      clerk.mountSignIn(signInElement);
    }

    initialized = true;

    console.log("Clerk initialized successfully");
  } catch (error) {
    console.error("Clerk initialization failed:", error);
  }
}

document.addEventListener("turbo:load", initializeClerk);
