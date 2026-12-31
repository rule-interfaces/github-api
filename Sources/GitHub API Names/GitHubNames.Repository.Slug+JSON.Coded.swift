public import Coder
public import JSON

extension GitHubNames.Repository.Slug: JSON.Coded {

    @usableFromInline
    internal static func validated(_ text: String) throws(JSON.Error) -> GitHubNames.Repository.Slug {
        guard let slug = GitHubNames.Repository.Slug(text) else { throw .typeMismatch(expected: "owner/name", got: "\"\(text)\"") }
        return slug
    }

    @usableFromInline
    internal static func text(_ slug: borrowing GitHubNames.Repository.Slug) throws(JSON.Error) -> String {
        slug.description
    }

    @inlinable
    public static var coder: Map<String, GitHubNames.Repository.Slug, JSON.Error>.Coder<JSON.String> {
        Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
    }
}
