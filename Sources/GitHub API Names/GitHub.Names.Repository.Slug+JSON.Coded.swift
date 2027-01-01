public import Coder
public import JSON

extension GitHub.Names.Repository.Slug: JSON.Coded {

    @usableFromInline
    internal static func validated(_ text: String) throws(JSON.Error) -> GitHub.Names.Repository.Slug {
        guard let slug = GitHub.Names.Repository.Slug(text) else { throw .typeMismatch(expected: "owner/name", got: "\"\(text)\"") }
        return slug
    }

    @usableFromInline
    internal static func text(_ slug: borrowing GitHub.Names.Repository.Slug) throws(JSON.Error) -> String {
        slug.description
    }

    @inlinable
    public static var coder: Map<String, GitHub.Names.Repository.Slug, JSON.Error>.Coder<JSON.String> {
        Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
    }
}
