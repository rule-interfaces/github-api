#if Identity
    public import Git
    public import GitHub_API
    public import GitHub_API_Names

    extension GitHub.API.Workflow {
        @frozen public struct Reference: Hashable, Sendable {
            public let repository: GitHub.API.Repository.Slug
            public let path: Git.Path
            public let ref: Git.Ref.Name

            public init(repository: GitHub.API.Repository.Slug, path: Git.Path, ref: Git.Ref.Name) {
                self.repository = repository
                self.path = path
                self.ref = ref
            }
        }
    }

    extension GitHub.API.Workflow.Reference: LosslessStringConvertible {
        public init?(_ description: String) {
            guard let slash = description.firstIndex(of: "/"),
                let end = description[description.index(after: slash)...].firstIndex(of: "/"),
                let repository = GitHub.API.Repository.Slug(description[..<end]),
                let at = description[end...].firstIndex(of: "@"),
                let path = Git.Path(rawValue: String(description[description.index(after: end)..<at])),
                let ref = Git.Ref.Name(rawValue: String(description[description.index(after: at)...]))
            else { return nil }
            self.init(repository: repository, path: path, ref: ref)
        }

        public var description: String {
            let (owner, name) = (repository.owner.underlying, repository.name.underlying)
            let (path, ref) = (path.description, ref.description)
            var text = ""
            text.reserveCapacity(owner.utf8.count + name.utf8.count + path.utf8.count + ref.utf8.count + 3)
            text += owner
            text += "/"
            text += name
            text += "/"
            text += path
            text += "@"
            text += ref
            return text
        }
    }
#endif
