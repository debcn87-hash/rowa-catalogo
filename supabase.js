
(() => {
    const SUPABASE_URL = "https://fzmzzkyxmvhctdktenqn.supabase.co";

    const SUPABASE_PUBLISHABLE_KEY = "sb_publishable_c7eqtT0Ge0a1PmF1fiYz-w_zP3s8JnU";

    if (!window.supabase || !window.supabase.createClient) {
        console.error("No se pudo cargar Supabase JS.");
        return;
    }

    window.rowaSupabase = window.supabase.createClient(
        SUPABASE_URL,
        SUPABASE_PUBLISHABLE_KEY
    );

    console.log("Cliente Supabase ROWA inicializado correctamente.");
})();
