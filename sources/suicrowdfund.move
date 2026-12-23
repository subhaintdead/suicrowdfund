module suicrowdfund::fund;


use std::string::String;

public struct Campaign has key { // i hate the uppercase struct naming
id: UID,
creator: address,
title: String,
description: String,
img_url: String, // we just gonna take a url instead of image, polish later
raised: u64,
donors: u64,

}

public fun create(
title: String,
description: String,
img_url: String,
ctx: &mut TxContext,
):

ID {
let campaign = Campaign {
id: object::new(ctx),
creator: ctx.sender(),
title,
description,
img_url,
raised: 0,
donors: 0,

};

let id = object::id(&campaign);
transfer::share_object(campaign); 
id // this is what happens when your mom calls you for the 100th time and you lose track of what u were doin
}
