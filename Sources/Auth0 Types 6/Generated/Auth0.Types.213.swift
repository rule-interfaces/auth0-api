public import Auth0_Types_1
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FormComponent: Hashable, Sendable, JSON.Coded {
        indirect case formBlock(Auth0.FormBlock)
        indirect case formWidget(Auth0.FormWidget)
        indirect case formField(Auth0.FormField)
        case other(JSON)
    }
}

extension Auth0.FormComponent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .formBlock(try Auth0.FormBlock.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .formWidget(try Auth0.FormWidget.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .formField(try Auth0.FormField.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formBlock(let value): try Auth0.FormBlock.coder.json(value)
                case .formWidget(let value): try Auth0.FormWidget.coder.json(value)
                case .formField(let value): try Auth0.FormField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
