import coreWebVitals from "eslint-config-next/core-web-vitals";
import typescript from "eslint-config-next/typescript";

/** @type {import('eslint').Linter.Config[]} */
const config = [
  {
    // main.ts is the Deno entrypoint for Supabase Compute, linted by deno lint.
    ignores: [
      ".next/**",
      "out/**",
      "node_modules/**",
      "next-env.d.ts",
      "main.ts",
    ],
  },
  ...coreWebVitals,
  ...typescript,
];

export default config;
