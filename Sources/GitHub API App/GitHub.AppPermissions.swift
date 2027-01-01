#if App
    internal import Byte
    internal import GitHub_API
    internal import JSON

    extension GitHub.AppPermissions {
        init(_ permissions: [GitHub.App.Permission]) throws(GitHub.App.Error) {
            let stated = JSON.object(permissions.map { ($0.name, .string($0.level)) })
            let kept: JSON
            do throws(JSON.Error) {
                self = try Self.coder.parse(stated.serialize())
                let written: [Byte] = try Self.coder.serialize(self)
                kept = try JSON.parse(written)
            } catch {
                throw .permission("a permission is not one GitHub knows: \(error)")
            }
            for permission in permissions where Swift.String(kept[permission.name]) != permission.level {
                throw .permission("GitHub knows no permission \(permission.name)=\(permission.level)")
            }
        }
    }
#endif
