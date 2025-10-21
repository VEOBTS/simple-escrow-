module escrow::helpers {
    const E_INVALID_AMOUNT: u64 = 1;
    const E_UNAUTHORIZED: u64 = 2;
    const E_ALREADY_COMPLETED: u64 = 3;

    public fun check_amount(amt: u64) {
        assert!(amt > 0, E_INVALID_AMOUNT);
    }

    public fun check_caller(expected: address, actual: address) {
        assert!(expected == actual, E_UNAUTHORIZED);
    }

    public fun check_not_completed(done: bool) {
        assert!(!done, E_ALREADY_COMPLETED);
    }
}
