module scholarflow_core::grant;

use iota::event;
// use iota::object::{Self, UID, ID};
// use iota::transfer;
// use iota::tx_context::{Self, TxContext};

public struct AdminCap has key {
    id: UID,
}

public struct Grant has key {
    id: UID,
    student: address,
    amount: u64,
}

public struct GrantMinted has copy, drop, store {
    student: address,
    amount: u64,
    grant_id: ID,
}

fun init(ctx: &mut TxContext) {
    let cap = AdminCap { id: object::new(ctx) };
    let publisher = tx_context::sender(ctx);
    transfer::transfer(cap, publisher);
}

public entry fun mint(student: address, amount: u64, _cap: &AdminCap, ctx: &mut TxContext) {
    let grant = Grant { id: object::new(ctx), amount, student };

    event::emit(GrantMinted {
        student,
        amount,
        grant_id: object::id(&grant),
    });

    transfer::transfer(grant, student);
}

// NOTE: send student: address get grant_id
// Share an on-chain Registry object that anyone can read
// Add a write-gated index_grant entry for admins to insert student → grant
// Emit GrantIndexed when the index changes
// Chain actions (mint → index) in a single PTB
