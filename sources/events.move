module escrow::events {
    use sui::event;

    public struct EscrowCreated has copy, drop {
        id: ID,
        buyer: address,
        seller: address,
        amount: u64
    }

    public struct EscrowReleased has copy, drop {
        id: ID,
        to: address,
        amount: u64
    }

    public struct EscrowRefunded has copy, drop {
        id: ID,
        to: address,
        amount: u64
    }

    public fun emit_created(id: ID, buyer: address, seller: address, amount: u64) {
        event::emit(EscrowCreated { id, buyer, seller, amount });
    }

    public fun emit_released(id: ID, to: address, amount: u64) {
        event::emit(EscrowReleased { id, to, amount });
    }

    public fun emit_refunded(id: ID, to: address, amount: u64) {
        event::emit(EscrowRefunded { id, to, amount });
    }
}
