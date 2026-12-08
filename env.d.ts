/// <reference types="vite/client" />

interface ImportMetaEnv {
  readonly VITE_TEST_MESSAGE: string
}

interface ImportMeta {
  readonly env: ImportMetaEnv
}
