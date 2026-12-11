import Facebook
public import Facebook_Graph

extension Facebook.Graph.Containers {
    public static var invented: Self {
        Self(
            create: { input throws(Facebook.Failure) in
                Facebook.Reference(id: Facebook.Graph.Container.ID("container_" + input.account.description))
            },
            retrieve: { input throws(Facebook.Failure) in
                Facebook.Graph.Container(id: input.id, status: "FINISHED", reason: "Finished: Media has been uploaded and it is ready to be published.")
            },
            publish: { input throws(Facebook.Failure) in
                Facebook.Reference(id: Facebook.Graph.Media.ID("media_" + input.creation.container.description))
            }
        )
    }
}
