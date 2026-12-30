import type { Metadata, Viewport } from "next";
import { SITE_URL } from "@/lib/site";
import "./globals.css";

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
};

// Search Console verification. The token comes from the site owner (Search
// Console > Settings > Ownership verification > HTML tag, the `content`
// value). Leave unset to omit the tag entirely.
const GOOGLE_SITE_VERIFICATION = process.env.NEXT_PUBLIC_GOOGLE_SITE_VERIFICATION;

export const metadata: Metadata = {
  metadataBase: new URL(SITE_URL),
  applicationName: "ReloGo",
  ...(GOOGLE_SITE_VERIFICATION
    ? { verification: { google: GOOGLE_SITE_VERIFICATION } }
    : {}),
  title: "Moving Across Canada Checklist - ReloGo",
  description:
    "Moving to another province or territory? ReloGo organizes common government tasks, suggested timing, and official-source links into one personalized checklist.",
  alternates: {
    // Pages with their own paths (/privacy, /terms) override this per-page.
    canonical: "/",
  },
  openGraph: {
    // No title/description here on purpose: they fall back to each page's
    // own metadata, so /privacy and /terms keep their titles in share cards.
    siteName: "ReloGo",
    url: "/",
    type: "website",
    locale: "en_CA",
    images: [{ url: "/og.png", alt: "ReloGo, a Canadian interprovincial move checklist" }],
  },
  twitter: {
    card: "summary_large_image",
    images: ["/og.png"],
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
