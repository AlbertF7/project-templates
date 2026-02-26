import Fastify from "fastify";

const server = Fastify({ logger: true });

server.get("/", async () => {
  return { status: "ok" };
});

server.listen({ port: 3000, host: "0.0.0.0" }, (err) => {
  if (err) {
    server.log.error(err);
    process.exit(1);
  }
});
