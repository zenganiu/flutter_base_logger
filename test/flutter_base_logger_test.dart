import 'package:flutter_base_logger/flutter_base_logger.dart';
import 'package:flutter_base_logger/net/net_entity.dart';
import 'package:flutter_base_logger/print/print_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    Logger.setLogEnabled(true);
    Logger.setLogConfig(hasReverse: true, hasPrintLog: false, hasWriteLog: true, hasPrintNet: false, hasWriteNet: true, maxLimit: 100);
    PrintEntity.clear();
    NetEntity.clear();
  });

  test('info 写入日志列表', () {
    Logger.info('hello', title: 'unit-test');
    expect(PrintEntity.list.length, 1);
    expect(PrintEntity.list.first.content, 'hello');
    expect(PrintEntity.list.first.title, 'unit-test');
    expect(PrintEntity.list.first.type.name, 'info');
  });

  test('disabled 时不写入日志', () {
    Logger.setLogEnabled(false);
    Logger.error('boom');
    expect(PrintEntity.list, isEmpty);
  });

  test('hasWriteLog=false 时只打印不写入', () {
    Logger.debug('temp', hasWriteLog: false);
    expect(PrintEntity.list, isEmpty);
  });

  test('net 写入网络日志并注册类型筛选', () {
    Logger.net(api: '/api/user', method: 'GET', statusCode: 200, spendTime: 12);
    expect(NetEntity.list.length, 1);
    expect(NetEntity.list.first.api, '/api/user');
    expect(NetEntity.types, contains('[http]'));
  });

  test('clear 同时清空日志与网络日志', () {
    Logger.warn('log');
    Logger.net(api: '/api/order');
    Logger.clear();
    expect(PrintEntity.list, isEmpty);
    expect(NetEntity.list, isEmpty);
    expect(NetEntity.types, [NetEntity.all]);
  });

  test('maxLimit 超限后自动淘汰', () {
    Logger.setLogConfig(maxLimit: 10);
    for (var i = 0; i < 25; i++) {
      Logger.info('msg-$i');
    }
    expect(PrintEntity.list.length, lessThanOrEqualTo(10 + (10 * 0.2).ceil()));
  });
}