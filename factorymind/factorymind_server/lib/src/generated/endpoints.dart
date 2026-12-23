/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:factorymind_server/src/generated/score_weights_dto.dart'
    as _ido3vx5n;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/factory_endpoint.dart' as _i0wmyh21;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'factory': _i0wmyh21.FactoryEndpoint()
        ..initialize(
          server,
          'factory',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['factory'] = _is.EndpointConnector(
      name: 'factory',
      endpoint: endpoints['factory']!,
      methodConnectors: {
        'bootstrapSession': _is.MethodConnector(
          name: 'bootstrapSession',
          params: {
            'existingToken': _is.ParameterDescription(
              name: 'existingToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'displayLabel': _is.ParameterDescription(
              name: 'displayLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .bootstrapSession(
                    session,
                    params['existingToken'],
                    params['displayLabel'],
                  ),
        ),
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .getDashboard(
                    session,
                    params['sessionToken'],
                  ),
        ),
        'getTelemetry': _is.MethodConnector(
          name: 'getTelemetry',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'machineCode': _is.ParameterDescription(
              name: 'machineCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .getTelemetry(
                    session,
                    params['sessionToken'],
                    params['machineCode'],
                    params['limit'],
                  ),
        ),
        'stepSimulation': _is.MethodConnector(
          name: 'stepSimulation',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticks': _is.ParameterDescription(
              name: 'ticks',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .stepSimulation(
                    session,
                    params['sessionToken'],
                    params['ticks'],
                  ),
        ),
        'updateSettings': _is.MethodConnector(
          name: 'updateSettings',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isRunning': _is.ParameterDescription(
              name: 'isRunning',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'speedMultiplier': _is.ParameterDescription(
              name: 'speedMultiplier',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'seed': _is.ParameterDescription(
              name: 'seed',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'llmEnabled': _is.ParameterDescription(
              name: 'llmEnabled',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'activeRole': _is.ParameterDescription(
              name: 'activeRole',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .updateSettings(
                    session,
                    params['sessionToken'],
                    params['isRunning'],
                    params['speedMultiplier'],
                    params['seed'],
                    params['llmEnabled'],
                    params['activeRole'],
                  ),
        ),
        'resetFactory': _is.MethodConnector(
          name: 'resetFactory',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newSeed': _is.ParameterDescription(
              name: 'newSeed',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .resetFactory(
                    session,
                    params['sessionToken'],
                    params['newSeed'],
                  ),
        ),
        'injectFault': _is.MethodConnector(
          name: 'injectFault',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'machineCode': _is.ParameterDescription(
              name: 'machineCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'faultType': _is.ParameterDescription(
              name: 'faultType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'depletePartForShortage': _is.ParameterDescription(
              name: 'depletePartForShortage',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .injectFault(
                    session,
                    params['sessionToken'],
                    params['machineCode'],
                    params['faultType'],
                    params['depletePartForShortage'],
                  ),
        ),
        'launchScenario': _is.MethodConnector(
          name: 'launchScenario',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'scenarioKey': _is.ParameterDescription(
              name: 'scenarioKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .launchScenario(
                    session,
                    params['sessionToken'],
                    params['scenarioKey'],
                  ),
        ),
        'getImpactGraph': _is.MethodConnector(
          name: 'getImpactGraph',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sourceMachineCode': _is.ParameterDescription(
              name: 'sourceMachineCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .getImpactGraph(
                    session,
                    params['sessionToken'],
                    params['sourceMachineCode'],
                  ),
        ),
        'rerankPlans': _is.MethodConnector(
          name: 'rerankPlans',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'weights': _is.ParameterDescription(
              name: 'weights',
              type: _is.getType<_ido3vx5n.ScoreWeightsDto>(),
              nullable: false,
            ),
            'incidentCode': _is.ParameterDescription(
              name: 'incidentCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .rerankPlans(
                    session,
                    params['sessionToken'],
                    params['weights'],
                    params['incidentCode'],
                  ),
        ),
        'submitApprovalDecision': _is.MethodConnector(
          name: 'submitApprovalDecision',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incidentCode': _is.ParameterDescription(
              name: 'incidentCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'planCode': _is.ParameterDescription(
              name: 'planCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'decision': _is.ParameterDescription(
              name: 'decision',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .submitApprovalDecision(
                    session,
                    params['sessionToken'],
                    params['incidentCode'],
                    params['planCode'],
                    params['decision'],
                    params['reason'],
                  ),
        ),
        'createOrder': _is.MethodConnector(
          name: 'createOrder',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'productType': _is.ParameterDescription(
              name: 'productType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'quantity': _is.ParameterDescription(
              name: 'quantity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'deadlineMinutes': _is.ParameterDescription(
              name: 'deadlineMinutes',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .createOrder(
                    session,
                    params['sessionToken'],
                    params['productType'],
                    params['quantity'],
                    params['priority'],
                    params['deadlineMinutes'],
                  ),
        ),
        'updateOrderPriority': _is.MethodConnector(
          name: 'updateOrderPriority',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'orderCode': _is.ParameterDescription(
              name: 'orderCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .updateOrderPriority(
                    session,
                    params['sessionToken'],
                    params['orderCode'],
                    params['priority'],
                  ),
        ),
        'adjustInventoryStock': _is.MethodConnector(
          name: 'adjustInventoryStock',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sku': _is.ParameterDescription(
              name: 'sku',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'deltaQty': _is.ParameterDescription(
              name: 'deltaQty',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .adjustInventoryStock(
                    session,
                    params['sessionToken'],
                    params['sku'],
                    params['deltaQty'],
                  ),
        ),
        'updateQualityBatch': _is.MethodConnector(
          name: 'updateQualityBatch',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'batchCode': _is.ParameterDescription(
              name: 'batchCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .updateQualityBatch(
                    session,
                    params['sessionToken'],
                    params['batchCode'],
                    params['action'],
                    params['note'],
                  ),
        ),
        'getAuditEvents': _is.MethodConnector(
          name: 'getAuditEvents',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'eventType': _is.ParameterDescription(
              name: 'eventType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'incidentCode': _is.ParameterDescription(
              name: 'incidentCode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .getAuditEvents(
                    session,
                    params['sessionToken'],
                    params['eventType'],
                    params['incidentCode'],
                    params['limit'],
                    params['offset'],
                  ),
        ),
        'runEvaluationBenchmark': _is.MethodConnector(
          name: 'runEvaluationBenchmark',
          params: {
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'scenarioKey': _is.ParameterDescription(
              name: 'scenarioKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .runEvaluationBenchmark(
                    session,
                    params['sessionToken'],
                    params['scenarioKey'],
                  ),
        ),
        'getHealth': _is.MethodConnector(
          name: 'getHealth',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['factory'] as _i0wmyh21.FactoryEndpoint)
                  .getHealth(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
