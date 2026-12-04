import type { NextConfig } from "next";

// Base44 sandbox preview only: the preview proxy forwards a different host than
// the browser's Origin, which Next blocks for dev resources and Server Actions.
// Gated on the sandbox flag so production behaviour is unchanged.
const previewHost =
  process.env.BASE44_PREVIEW_MODE === "1" && process.env.BASE44_PUBLIC_HOST_SUFFIX
    ? `3000-${process.env.BASE44_PUBLIC_HOST_SUFFIX}`
    : null;

const nextConfig: NextConfig = previewHost
  ? {
      allowedDevOrigins: [previewHost],
      experimental: { serverActions: { allowedOrigins: [previewHost] } },
    }
  : {};

export default nextConfig;
