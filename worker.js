export default {
  async fetch(request, env) {
    return new Response("Merhaba! Bu Worker ve bağlı KV ad alanı OpenTofu ile tanımlandı, GitHub Actions ile kuruldu.", {
      headers: { "content-type": "text/plain; charset=utf-8" },
    });
  },
};