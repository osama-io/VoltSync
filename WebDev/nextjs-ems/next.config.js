/** @type {import('next').NextConfig} */
const nextConfig = {
  experimental: {
    typedRoutes: true,
  },
  images: {
    domains: [],
  },
  eslint: {
    dirs: ["app", "components", "lib", "hooks", "store", "types"],
  },
  typescript: {
    ignoreBuildErrors: false,
  },
  swcMinify: true,
  compress: true,
  poweredByHeader: false,
};

module.exports = nextConfig;
