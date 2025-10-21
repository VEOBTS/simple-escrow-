#[allow(unused_use)]
module escrow::escrow {
    use sui::balance::{Self, Balance};
    use escrow::events;
    use escrow::helpers;
    use sui::coin::{Self, Coin};
    use sui::sui::SUI;



    public struct Escrow<phantom T> has key {
        id: UID,
        buyer: address,
        seller: address,
        funds: Balance<T>,
        completed: bool
    }

    public fun create<SUI>(
        buyer: address,
        seller: address,
        payment: Coin<SUI>,
        ctx: &mut TxContext
    ) {
        let bal = coin::into_balance<SUI>(payment);
        let amt = balance::value(&bal);
        helpers::check_amount(amt);
        
        let id = object::new(ctx);
        let escrow_id = object::uid_to_inner(&id);
        
        events::emit_created(escrow_id, buyer, seller, amt);
        
        transfer::share_object(Escrow {
            id,
            buyer,
            seller,
            funds: bal,
            completed: false
        });
    }

    public fun release<T>(e: &mut Escrow<T>, ctx: &mut TxContext) {
        helpers::check_caller(e.buyer, tx_context::sender(ctx));
        helpers::check_not_completed(e.completed);
        
        let amt = balance::value(&e.funds);
        let bal = balance::withdraw_all(&mut e.funds);
        
        transfer::public_transfer(coin::from_balance(bal, ctx), e.seller);
        e.completed = true;
        
        events::emit_released(object::uid_to_inner(&e.id), e.seller, amt);
    }

    public fun refund<T>(e: &mut Escrow<T>, ctx: &mut TxContext) {
        helpers::check_caller(e.seller, tx_context::sender(ctx));
        helpers::check_not_completed(e.completed);
        
        let amt = balance::value(&e.funds);
        let bal = balance::withdraw_all(&mut e.funds);
        
        transfer::public_transfer(coin::from_balance(bal, ctx), e.buyer);
        e.completed = true;
        
        events::emit_refunded(object::uid_to_inner(&e.id), e.buyer, amt);
    }
}