import Facebook
public import Facebook_Graph

extension Facebook.Graph.Accounts {
    public static func holding(_ accounts: [Facebook.Graph.Account]) -> Self {
        Self(retrieve: { input throws(Facebook.Failure) in
            guard let account = accounts.first(where: { $0.id == input.id }) else { throw .missing }
            return account
        })
    }
}
