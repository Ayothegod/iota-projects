module scholarflow_core::registry;

use iota::event;
use iota::table::{Self as table, Table};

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
}