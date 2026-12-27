public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowAction: Hashable, Sendable, JSON.Coded {
        indirect case flowActionActivecampaign(Auth0.FlowActionActivecampaign)
        indirect case flowActionAirtable(Auth0.FlowActionAirtable)
        indirect case flowActionAuth0(Auth0.FlowActionAuth0)
        indirect case flowActionBigquery(Auth0.FlowActionBigqueryInsertRows)
        indirect case flowActionClearbit(Auth0.FlowActionClearbit)
        indirect case flowActionEmail(Auth0.FlowActionEmailVerifyEmail)
        indirect case flowActionFlow(Auth0.FlowActionFlow)
        indirect case flowActionGoogleSheets(Auth0.FlowActionGoogleSheetsAddRow)
        indirect case flowActionHttp(Auth0.FlowActionHttpSendRequest)
        indirect case flowActionHubspot(Auth0.FlowActionHubspot)
        indirect case flowActionJson(Auth0.FlowActionJson)
        indirect case flowActionJwt(Auth0.FlowActionJwt)
        indirect case flowActionMailchimp(Auth0.FlowActionMailchimpUpsertMember)
        indirect case flowActionMailjet(Auth0.FlowActionMailjetSendEmail)
        indirect case flowActionOtp(Auth0.FlowActionOtp)
        indirect case flowActionPipedrive(Auth0.FlowActionPipedrive)
        indirect case flowActionSalesforce(Auth0.FlowActionSalesforce)
        indirect case flowActionSendgrid(Auth0.FlowActionSendgridSendEmail)
        indirect case flowActionSlack(Auth0.FlowActionSlackPostMessage)
        indirect case flowActionStripe(Auth0.FlowActionStripe)
        indirect case flowActionTelegram(Auth0.FlowActionTelegramSendMessage)
        indirect case flowActionTwilio(Auth0.FlowActionTwilio)
        indirect case flowActionWhatsapp(Auth0.FlowActionWhatsappSendMessage)
        indirect case flowActionXml(Auth0.FlowActionXml)
        indirect case flowActionZapier(Auth0.FlowActionZapierTriggerWebhook)
        case other(JSON)
    }
}

extension Auth0.FlowAction {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionActivecampaign(try Auth0.FlowActionActivecampaign.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionAirtable(try Auth0.FlowActionAirtable.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionAuth0(try Auth0.FlowActionAuth0.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionBigquery(try Auth0.FlowActionBigqueryInsertRows.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionClearbit(try Auth0.FlowActionClearbit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionEmail(try Auth0.FlowActionEmailVerifyEmail.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionFlow(try Auth0.FlowActionFlow.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionGoogleSheets(try Auth0.FlowActionGoogleSheetsAddRow.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionHttp(try Auth0.FlowActionHttpSendRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionHubspot(try Auth0.FlowActionHubspot.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionJson(try Auth0.FlowActionJson.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionJwt(try Auth0.FlowActionJwt.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionMailchimp(try Auth0.FlowActionMailchimpUpsertMember.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionMailjet(try Auth0.FlowActionMailjetSendEmail.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionOtp(try Auth0.FlowActionOtp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionPipedrive(try Auth0.FlowActionPipedrive.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionSalesforce(try Auth0.FlowActionSalesforce.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionSendgrid(try Auth0.FlowActionSendgridSendEmail.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionSlack(try Auth0.FlowActionSlackPostMessage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionStripe(try Auth0.FlowActionStripe.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionTelegram(try Auth0.FlowActionTelegramSendMessage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionTwilio(try Auth0.FlowActionTwilio.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionWhatsapp(try Auth0.FlowActionWhatsappSendMessage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .flowActionXml(try Auth0.FlowActionXml.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .flowActionZapier(try Auth0.FlowActionZapierTriggerWebhook.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionActivecampaign(let value): try Auth0.FlowActionActivecampaign.coder.json(value)
                case .flowActionAirtable(let value): try Auth0.FlowActionAirtable.coder.json(value)
                case .flowActionAuth0(let value): try Auth0.FlowActionAuth0.coder.json(value)
                case .flowActionBigquery(let value): try Auth0.FlowActionBigqueryInsertRows.coder.json(value)
                case .flowActionClearbit(let value): try Auth0.FlowActionClearbit.coder.json(value)
                case .flowActionEmail(let value): try Auth0.FlowActionEmailVerifyEmail.coder.json(value)
                case .flowActionFlow(let value): try Auth0.FlowActionFlow.coder.json(value)
                case .flowActionGoogleSheets(let value): try Auth0.FlowActionGoogleSheetsAddRow.coder.json(value)
                case .flowActionHttp(let value): try Auth0.FlowActionHttpSendRequest.coder.json(value)
                case .flowActionHubspot(let value): try Auth0.FlowActionHubspot.coder.json(value)
                case .flowActionJson(let value): try Auth0.FlowActionJson.coder.json(value)
                case .flowActionJwt(let value): try Auth0.FlowActionJwt.coder.json(value)
                case .flowActionMailchimp(let value): try Auth0.FlowActionMailchimpUpsertMember.coder.json(value)
                case .flowActionMailjet(let value): try Auth0.FlowActionMailjetSendEmail.coder.json(value)
                case .flowActionOtp(let value): try Auth0.FlowActionOtp.coder.json(value)
                case .flowActionPipedrive(let value): try Auth0.FlowActionPipedrive.coder.json(value)
                case .flowActionSalesforce(let value): try Auth0.FlowActionSalesforce.coder.json(value)
                case .flowActionSendgrid(let value): try Auth0.FlowActionSendgridSendEmail.coder.json(value)
                case .flowActionSlack(let value): try Auth0.FlowActionSlackPostMessage.coder.json(value)
                case .flowActionStripe(let value): try Auth0.FlowActionStripe.coder.json(value)
                case .flowActionTelegram(let value): try Auth0.FlowActionTelegramSendMessage.coder.json(value)
                case .flowActionTwilio(let value): try Auth0.FlowActionTwilio.coder.json(value)
                case .flowActionWhatsapp(let value): try Auth0.FlowActionWhatsappSendMessage.coder.json(value)
                case .flowActionXml(let value): try Auth0.FlowActionXml.coder.json(value)
                case .flowActionZapier(let value): try Auth0.FlowActionZapierTriggerWebhook.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
