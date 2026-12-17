module crowdfund::fund;


use::std::string::String;

public struct Campaign has key { // i hate the uppercase naming
id: UID,
creator: address,
}
