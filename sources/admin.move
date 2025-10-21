module escrow::admin {

    public struct AdminCap has key {
        id: UID
    }

    public struct Config has key {
        id: UID,
        paused: bool,
        fee_bps: u64
    }

    fun init(ctx: &mut TxContext) {
        transfer::transfer(
            AdminCap { id: object::new(ctx) },
            tx_context::sender(ctx)
        );
        
        transfer::share_object(Config {
            id: object::new(ctx),
            paused: false,
            fee_bps: 50
        });
    }

    public fun set_pause(_: &AdminCap, cfg: &mut Config, paused: bool) {
        cfg.paused = paused;
    }

    public fun set_fee(_: &AdminCap, cfg: &mut Config, fee: u64) {
        cfg.fee_bps = fee;
    }

    public fun is_paused(cfg: &Config): bool {
        cfg.paused
    }
}