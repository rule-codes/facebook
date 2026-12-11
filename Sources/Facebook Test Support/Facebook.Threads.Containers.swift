import Facebook
public import Facebook_Threads

extension Facebook.Threads.Containers {
    public static var invented: Self {
        Self(
            create: { input throws(Facebook.Failure) in
                Facebook.Reference(id: Facebook.Threads.Container.ID("container_" + input.profile.description))
            },
            retrieve: { input throws(Facebook.Failure) in
                Facebook.Threads.Container(id: input.id, status: "FINISHED")
            },
            publish: { input throws(Facebook.Failure) in
                Facebook.Reference(id: Facebook.Threads.Post.ID("post_" + input.creation.container.description))
            }
        )
    }
}
