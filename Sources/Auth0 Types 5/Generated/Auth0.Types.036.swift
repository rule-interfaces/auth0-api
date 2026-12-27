public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum CreateFlowsVaultConnectionRequestContent: Hashable, Sendable, JSON.Coded {
        indirect case createFlowsVaultConnectionActivecampaign(Auth0.CreateFlowsVaultConnectionActivecampaign)
        indirect case createFlowsVaultConnectionAirtable(Auth0.CreateFlowsVaultConnectionAirtable)
        indirect case createFlowsVaultConnectionAuth0(Auth0.CreateFlowsVaultConnectionAuth0)
        indirect case createFlowsVaultConnectionBigquery(Auth0.CreateFlowsVaultConnectionBigquery)
        indirect case createFlowsVaultConnectionClearbit(Auth0.CreateFlowsVaultConnectionClearbit)
        indirect case createFlowsVaultConnectionDocusign(Auth0.CreateFlowsVaultConnectionDocusign)
        indirect case createFlowsVaultConnectionGoogleSheets(Auth0.CreateFlowsVaultConnectionGoogleSheets)
        indirect case createFlowsVaultConnectionHttp(Auth0.CreateFlowsVaultConnectionHttp)
        indirect case createFlowsVaultConnectionHubspot(Auth0.CreateFlowsVaultConnectionHubspot)
        indirect case createFlowsVaultConnectionJwt(Auth0.CreateFlowsVaultConnectionJwt)
        indirect case createFlowsVaultConnectionMailchimp(Auth0.CreateFlowsVaultConnectionMailchimp)
        indirect case createFlowsVaultConnectionMailjet(Auth0.CreateFlowsVaultConnectionMailjet)
        indirect case createFlowsVaultConnectionPipedrive(Auth0.CreateFlowsVaultConnectionPipedrive)
        indirect case createFlowsVaultConnectionSalesforce(Auth0.CreateFlowsVaultConnectionSalesforce)
        indirect case createFlowsVaultConnectionSendgrid(Auth0.CreateFlowsVaultConnectionSendgrid)
        indirect case createFlowsVaultConnectionSlack(Auth0.CreateFlowsVaultConnectionSlack)
        indirect case createFlowsVaultConnectionStripe(Auth0.CreateFlowsVaultConnectionStripe)
        indirect case createFlowsVaultConnectionTelegram(Auth0.CreateFlowsVaultConnectionTelegram)
        indirect case createFlowsVaultConnectionTwilio(Auth0.CreateFlowsVaultConnectionTwilio)
        indirect case createFlowsVaultConnectionWhatsapp(Auth0.CreateFlowsVaultConnectionWhatsapp)
        indirect case createFlowsVaultConnectionZapier(Auth0.CreateFlowsVaultConnectionZapier)
        case other(JSON)
    }
}

extension Auth0.CreateFlowsVaultConnectionRequestContent {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionActivecampaign(try Auth0.CreateFlowsVaultConnectionActivecampaign.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionAirtable(try Auth0.CreateFlowsVaultConnectionAirtable.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionAuth0(try Auth0.CreateFlowsVaultConnectionAuth0.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionBigquery(try Auth0.CreateFlowsVaultConnectionBigquery.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionClearbit(try Auth0.CreateFlowsVaultConnectionClearbit.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionDocusign(try Auth0.CreateFlowsVaultConnectionDocusign.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionGoogleSheets(try Auth0.CreateFlowsVaultConnectionGoogleSheets.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHttp(try Auth0.CreateFlowsVaultConnectionHttp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionHubspot(try Auth0.CreateFlowsVaultConnectionHubspot.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionJwt(try Auth0.CreateFlowsVaultConnectionJwt.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionMailchimp(try Auth0.CreateFlowsVaultConnectionMailchimp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionMailjet(try Auth0.CreateFlowsVaultConnectionMailjet.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionPipedrive(try Auth0.CreateFlowsVaultConnectionPipedrive.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSalesforce(try Auth0.CreateFlowsVaultConnectionSalesforce.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSendgrid(try Auth0.CreateFlowsVaultConnectionSendgrid.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionSlack(try Auth0.CreateFlowsVaultConnectionSlack.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionStripe(try Auth0.CreateFlowsVaultConnectionStripe.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionTelegram(try Auth0.CreateFlowsVaultConnectionTelegram.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionTwilio(try Auth0.CreateFlowsVaultConnectionTwilio.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .createFlowsVaultConnectionWhatsapp(try Auth0.CreateFlowsVaultConnectionWhatsapp.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .createFlowsVaultConnectionZapier(try Auth0.CreateFlowsVaultConnectionZapier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createFlowsVaultConnectionActivecampaign(let value): try Auth0.CreateFlowsVaultConnectionActivecampaign.coder.json(value)
                case .createFlowsVaultConnectionAirtable(let value): try Auth0.CreateFlowsVaultConnectionAirtable.coder.json(value)
                case .createFlowsVaultConnectionAuth0(let value): try Auth0.CreateFlowsVaultConnectionAuth0.coder.json(value)
                case .createFlowsVaultConnectionBigquery(let value): try Auth0.CreateFlowsVaultConnectionBigquery.coder.json(value)
                case .createFlowsVaultConnectionClearbit(let value): try Auth0.CreateFlowsVaultConnectionClearbit.coder.json(value)
                case .createFlowsVaultConnectionDocusign(let value): try Auth0.CreateFlowsVaultConnectionDocusign.coder.json(value)
                case .createFlowsVaultConnectionGoogleSheets(let value): try Auth0.CreateFlowsVaultConnectionGoogleSheets.coder.json(value)
                case .createFlowsVaultConnectionHttp(let value): try Auth0.CreateFlowsVaultConnectionHttp.coder.json(value)
                case .createFlowsVaultConnectionHubspot(let value): try Auth0.CreateFlowsVaultConnectionHubspot.coder.json(value)
                case .createFlowsVaultConnectionJwt(let value): try Auth0.CreateFlowsVaultConnectionJwt.coder.json(value)
                case .createFlowsVaultConnectionMailchimp(let value): try Auth0.CreateFlowsVaultConnectionMailchimp.coder.json(value)
                case .createFlowsVaultConnectionMailjet(let value): try Auth0.CreateFlowsVaultConnectionMailjet.coder.json(value)
                case .createFlowsVaultConnectionPipedrive(let value): try Auth0.CreateFlowsVaultConnectionPipedrive.coder.json(value)
                case .createFlowsVaultConnectionSalesforce(let value): try Auth0.CreateFlowsVaultConnectionSalesforce.coder.json(value)
                case .createFlowsVaultConnectionSendgrid(let value): try Auth0.CreateFlowsVaultConnectionSendgrid.coder.json(value)
                case .createFlowsVaultConnectionSlack(let value): try Auth0.CreateFlowsVaultConnectionSlack.coder.json(value)
                case .createFlowsVaultConnectionStripe(let value): try Auth0.CreateFlowsVaultConnectionStripe.coder.json(value)
                case .createFlowsVaultConnectionTelegram(let value): try Auth0.CreateFlowsVaultConnectionTelegram.coder.json(value)
                case .createFlowsVaultConnectionTwilio(let value): try Auth0.CreateFlowsVaultConnectionTwilio.coder.json(value)
                case .createFlowsVaultConnectionWhatsapp(let value): try Auth0.CreateFlowsVaultConnectionWhatsapp.coder.json(value)
                case .createFlowsVaultConnectionZapier(let value): try Auth0.CreateFlowsVaultConnectionZapier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
