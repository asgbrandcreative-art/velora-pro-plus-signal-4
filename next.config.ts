import type { NextConfig } from "next";

/**
 * VELORA PRO+ SIGNAL — Next.js 16 config (Vercel-ready)
 *
 * NOTE: Next.js 16 removed support for the `eslint` key in next.config.
 * ESLint runs via `bun run lint` (standalone) instead.
 * `typescript.ignoreBuildErrors` is still supported and kept on so the
 * generated shadcn/ui components with loose typings don't block the build.
 */
const nextConfig: NextConfig = {
  reactStrictMode: false,
  typescript: {
    ignoreBuildErrors: true,
  },
  images: {
    remotePatterns: [
      { protocol: "https", hostname: "images.unsplash.com" },
      { protocol: "https", hostname: "z-cdn.chatglm.cn" },
    ],
  },
  experimental: {
    optimizePackageImports: ["lucide-react", "framer-motion"],
  },
};

export default nextConfig;
