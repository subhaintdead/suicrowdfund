module crowdfund::fund;


use::std::string::String;

public struct Campaign has key { // i hate the uppercase struct naming
id: UID,
creator: address,
title: String,
description: String,
img_url: String, // we just gonna take a url instead of image, polish later


}

public fun create(
title: String,
description: String,
image_url: String,
ctx: &mut Txcontext,
):

ID {
let campaign = Campaign {
id: object::new(ctx),
creator: ctx.sender(),
title,
description,
}

let id = object::id(&campaign);
}
