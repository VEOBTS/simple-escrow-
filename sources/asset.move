#[allow(unused_use)]
module escrow::asset {
    use sui::coin::{Self, Coin};
    use sui::sui::SUI;

   public fun lock<T>(c: Coin<T>): Coin<T> {
    c
    }

    public fun unlock_and_send<T>(c: Coin<T>, to: address, _ctx: &mut TxContext) {
        transfer::public_transfer(c, to);
    }

    public fun get_value<T>(c: &Coin<T>): u64 {
        coin::value(c)
    }
}

