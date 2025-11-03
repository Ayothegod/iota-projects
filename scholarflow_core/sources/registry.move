module scholarflow_core::registry;

use iota::event;
use iota::table::{Self as table, Table};

// use iota::transfer;
// use iota::tx_context::{Self, TxContext};
// use std::option;

/// The shared Registry with an attached index of student -> grant ID.
public struct Registry has key {
    id: UID,
    by_student: Table<address, ID>,
}

/// Emitted when a student is indexed with a grant ID.
public struct GrantIndexed has copy, drop, store {
    student: address,
    grant_id: ID,
}

/// Create and share a Registry.
public entry fun create(_cap: &scholarflow_core::grant::AdminCap, ctx: &mut TxContext) {
    let reg = Registry {
        id: object::new(ctx),
        by_student: table::new<address, ID>(ctx),
    };
    transfer::share_object(reg);
}

public entry fun index_grant(
    reg: &mut Registry,
    student: address,
    grant_id: ID,
    _cap: &scholarflow_core::grant::AdminCap,
) {
    if (table::contains(&reg.by_student, student)) {
        table::remove(&mut reg.by_student, student);
    };

    table::add(&mut reg.by_student, student, grant_id);
    event::emit(GrantIndexed { student, grant_id });
    // abort 0;
}

// iota client call \
//   --package $PKG_ID \
//   --module grant \
//   --function mint \
//   --args $STUDENT_ADDR $AMOUNT $ADMIN_CAP_ID \
//   --gas-budget 100000000

// iota client ptb \
//   --move-call "$PKG_ID::grant::mint_return_id" "$STUDENT_ADDR" "$AMOUNT" @"$ADMIN_CAP_ID" \
//   --assign minted_id \
//   --move-call "$PKG_ID::registry::index_grant" @"$REGISTRY_ID" "$STUDENT_ADDR" minted_id @"$ADMIN_CAP_ID" \
//   --gas-budget 100000000


// iota client call \
//   --package $PKG_ID \
//   --module grant \
//   --function mint_return_id \
//   --args $STUDENT_ADDR $AMOUNT $ADMIN_CAP_ID \
//   --gas-budget 100000000

// iota client call \
//   --package $PKG_ID \
//   --module registry \
//   --function index_grant \
//   --args @$REGISTRY_ID $STUDENT_ADDR 0x9f0c6fb13a478bfbc2ffe2a76d3f15d7b18d125320803d856f65aeef8d442ac0 @$ADMIN_CAP_ID \
//   --gas-budget 100000000