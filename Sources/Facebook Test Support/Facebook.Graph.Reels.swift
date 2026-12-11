import Facebook
public import Facebook_Graph
import IETF_RFC_9110

extension Facebook.Graph.Reels {
    public static var invented: Self {
        Self(
            step: { input throws(Facebook.Failure) in
                switch input.step.phase {
                case .start:
                    let video = Facebook.Graph.Reel.ID("reel_" + input.page.description)
                    return Facebook.Graph.Reel.Step.Outcome(
                        video: video,
                        upload: "https://rupload.facebook.com/video-upload/" + Facebook.Graph.version + "/" + video.description
                    )

                case .finish:
                    guard input.step.video != nil else {
                        throw .refused(Facebook.Error(message: "video_id", type: "OAuthException", code: 100), .badRequest)
                    }
                    return Facebook.Graph.Reel.Step.Outcome(success: true)
                }
            },
            retrieve: { input throws(Facebook.Failure) in
                Facebook.Graph.Reel.invented(input.id)
            }
        )
    }
}
