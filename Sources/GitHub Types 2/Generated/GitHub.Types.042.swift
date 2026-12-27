public import Coder
public import GitHub
public import GitHub_Types_1
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension GitHub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsV2View: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var number: Int64
        public var name: Swift.String
        public var layout: GitHub.ProjectsV2View.Layout
        public var nodeId: Swift.String
        public var projectUrl: Swift.String
        public var htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var creator: GitHub.SimpleUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var visibleFields: [Int64]
        public var sortBy: [[GitHub.ProjectsV2View.SortBy]]
        public var groupBy: [Int64]
        public var verticalGroupBy: [Int64]
        public var filter: Swift.String?

        public init(
            id: Int64,
            number: Int64,
            name: Swift.String,
            layout: GitHub.ProjectsV2View.Layout,
            nodeId: Swift.String,
            projectUrl: Swift.String,
            htmlUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            creator: GitHub.SimpleUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            visibleFields: [Int64],
            sortBy: [[GitHub.ProjectsV2View.SortBy]],
            groupBy: [Int64],
            verticalGroupBy: [Int64],
            filter: Swift.String? = nil
        ) {
            self.id = id
            self.number = number
            self.name = name
            self.layout = layout
            self.nodeId = nodeId
            self.projectUrl = projectUrl
            self.htmlUrl = htmlUrl
            self.creator = creator
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.visibleFields = visibleFields
            self.sortBy = sortBy
            self.groupBy = groupBy
            self.verticalGroupBy = verticalGroupBy
            self.filter = filter
        }
    }
}

extension GitHub.ProjectsV2View.Layout {
    public init(rawValue: Swift.String) {
        self =
            switch rawValue {
            case "table": .table
            case "board": .board
            case "roadmap": .roadmap
            default: .other(rawValue)
            }
    }

    public var rawValue: Swift.String { description }

    public var description: Swift.String {
        switch self {
        case .table: "table"
        case .board: "board"
        case .roadmap: "roadmap"
        case .other(let value): value
        }
    }
}

extension GitHub.ProjectsV2View.SortBy {
    public static var coder: GitHub.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try Swift.String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try Swift.String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension GitHub.ProjectsV2View {
    public enum Layout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case table
        case board
        case roadmap
        case other(Swift.String)
    }
}

extension GitHub.ProjectsV2View {
    public enum SortBy: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(Swift.String)
        case other(JSON)
    }
}
