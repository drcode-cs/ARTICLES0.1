
import type { Metadata } from 'next';
import Script from 'next/script';
import './globals.css';
import SiteChrome from '@/components/SiteChrome';

export const metadata: Metadata = {
  metadataBase: new URL(
    process.env.NEXT_PUBLIC_SITE_URL || 'https://example.com'
  ),
  title: {
    default: 'EduPath | Scholarships, Tech Awareness & Study Visas',
    template: '%s | EduPath',
  },
  description:
    'Explore scholarship opportunities, technology awareness and student visa information. Learn, prepare and find official application resources.',

  other: {
    'google-adsense-account': 'ca-pub-8183191565231571',
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en">
      <body>
        <Script
          id="google-adsense"
          async
          strategy="afterInteractive"
          src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-8183191565231571"
          crossOrigin="anonymous"
        />

        <SiteChrome>{children}</SiteChrome>
      </body>
    </html>
  );
}
