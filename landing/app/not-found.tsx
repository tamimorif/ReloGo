import type { Metadata } from "next";
import Link from "next/link";
import SiteFooter from "@/components/SiteFooter";

// Static export emits this as 404.html; the host serves it with a real 404
// status. noindex keeps it out of search results.
export const metadata: Metadata = {
  title: "Page Not Found - ReloGo",
  robots: { index: false, follow: true },
};

export default function NotFound() {
  return (
    <main className="min-h-screen bg-hero-gradient">
      <section className="mx-auto max-w-xl px-6 py-24 text-center">
        <h1 className="text-4xl font-extrabold tracking-tight text-slate-900">
          Page not found
        </h1>
        <p className="mt-4 text-lg text-slate-600">
          That page does not exist. Head back to the{" "}
          <Link href="/" className="font-medium text-brand-600 underline">
            ReloGo Canadian move checklist
          </Link>{" "}
          or visit{" "}
          <Link href="/support" className="font-medium text-brand-600 underline">
            ReloGo support
          </Link>
          .
        </p>
      </section>
      <SiteFooter />
    </main>
  );
}
