// Entrypoint for the `roorooroo-web` Supabase Compute (see [compute.roorooroo-web]
// in supabase/config.toml). The site is a Next.js static export, so this only
// serves `out/` -- `next build` has to have run before `supabase compute push`,
// which uploads the directory as it is and runs no build of its own.

// frontend/package.json hides the root deno.json, which disables this rule.
// deno-lint-ignore no-import-prefix
import { serveDir } from "jsr:@std/http@1.1.4/file-server";

const fsRoot = new URL("./out", import.meta.url).pathname;
const notFound = new URL("./out/404.html", import.meta.url);

export default {
  async fetch(request: Request): Promise<Response> {
    const response = await serveDir(request, { fsRoot, quiet: true });
    if (response.status !== 404) return response;
    // serveDir's own 404 is a bare "Not Found"; use the page Next exported.
    return new Response(await Deno.readFile(notFound), {
      status: 404,
      headers: { "content-type": "text/html; charset=utf-8" },
    });
  },
};
