import { defineConfig } from 'astro/config';

// Update `site` once a custom domain is attached in infra/variables.tf.
export default defineConfig({
  site: 'https://example.com',
  output: 'static',
});
