export default {
  async fetch(request, env) {
    return new Response("Merhaba! Bu Worker OpenTofu ve GitHub Actions ile kuruldu.", {
      headers: { "content-type": "text/plain; charset=utf-8" },
    });
  },
};