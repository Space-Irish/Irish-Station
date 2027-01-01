import { useState } from 'react';
import { Box, Button, Flex, Icon, Input, Section, Stack } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { AccessList, AccessRegion } from './common/AccessList';

type Part = { ref: string; id: string; name: string };
type Data = {
  parts: Part[];
  selected: string;
  id: string;
  revision: number;
  memory: boolean;
  targets: string[];
  machine?: string;
  powerDrawWatts?: number;
  missing: string[];
  notice?: string;
  failed: boolean;
  stored: boolean;
  value: number;
  local?: number;
  override?: number;
  fromMemory: boolean;
  present: boolean;
  access: number[];
  regions: AccessRegion[];
  one: boolean;
};

const labels: Record<string, string> = {
  regulator: 'Регулятор напряжения',
  memory: 'Блок памяти',
  bus: 'Шина данных',
  actuator: 'Мотор',
  sensor: 'Сенсор движения',
  access: 'Сканер доступа',
  pressure: 'Датчик давления',
  gas: 'Датчик газа',
  temperature: 'Датчик температуры',
  led: 'Светодиод',
  screen: 'Экран',
  speaker: 'Динамик',
  fuse: 'Предохранитель',
  distributor: 'Распределитель',
};

export const MachineryEncoder = () => {
  const { act, data } = useBackend<Data>();
  const { machine, powerDrawWatts, parts = [], revision } = data;
  const selected = parts.find((p) => p.ref === data.selected);
  return (
    <Window width={840} height={610} title="Декодер • Диагностика и прошивка">
      <Window.Content>
        <Stack vertical fill>
          <Stack.Item>
            <Section>
              <Flex align="center">
                <Flex.Item grow>
                  <Icon name="microchip" color="teal" /> <b>{machine || 'Отдельный модуль'}</b>
                </Flex.Item>
                {!!machine && <Flex.Item>Потребление {powerDrawWatts ?? '—'} Вт</Flex.Item>}
              </Flex>
            </Section>
          </Stack.Item>
          <Stack.Item grow>
            <Stack fill>
              <Stack.Item width="240px">
                <Section fill scrollable title={'Модули · ' + parts.length}>
                  {parts.map((p) => (
                    <Button
                      fluid
                      key={p.ref}
                      selected={p.ref === data.selected}
                      mb={0.5}
                      onClick={() => act('select', { ref: p.ref, revision })}
                    >
                      <Box py={0.4}>
                        <Icon name="microchip" /> {labels[p.id] || p.name}
                      </Box>
                    </Button>
                  ))}
                  {!!data.missing?.length && (
                    <Box mt={1} color="label">
                      Свободные слоты
                      <br />
                      {data.missing.map((id) => labels[id] || id).join(' · ')}
                    </Box>
                  )}
                </Section>
              </Stack.Item>
              <Stack.Item grow>
                {selected ? (
                  <Editor key={revision} part={selected} />
                ) : (
                  <Section fill title="Нет установленных модулей">
                    Установите деталь вручную и подключите декодер.
                  </Section>
                )}
              </Stack.Item>
            </Stack>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const Editor = ({ part }: { part: Part }) => {
  const { act, data } = useBackend<Data>();
  const { id, memory, revision, regions = [], machine, failed } = data;
  const [value, setValue] = useState(String(data.value ?? 0));
  const [one, setOne] = useState(!!data.one);
  const [access, setAccess] = useState<number[]>(data.access || []);
  const [confirm, setConfirm] = useState('');
  const [blind, setBlind] = useState(false);
  const voltage = id === 'regulator';
  const valid = !voltage || (/^\d+$/.test(value) && Number(value) <= 240);
  const programmable = id === 'bus' || data.targets.includes(id);
  const format = (n?: number) => (typeof n !== 'number' ? '—' : voltage ? n + ' В' : n ? 'Вкл.' : 'Выкл.');
  const group = (region?: number) =>
    regions.filter((r) => region === undefined || r.regid === region).flatMap((r) => r.accesses.map((a) => a.ref));
  const send = (action: string) => (confirm === action ? act(action, { revision }) : setConfirm(action));
  return (
    <Section
      fill
      scrollable
      title={labels[part.id] || part.name}
      buttons={
        <>
          <Button icon="sync" onClick={() => act('read', { revision })}>
            Считать
          </Button>
          {!!machine && (
            <Button icon="eject" color="average" onClick={() => send('eject')}>
              {confirm === 'eject' ? 'Подтвердить' : 'Извлечь'}
            </Button>
          )}
        </>
      }
    >
      {!!data.notice && (
        <Box color="yellow" mb={1}>
          {data.notice}
        </Box>
      )}
      {!!memory && (
        <Box mb={1}>
          {data.targets.map((target) => (
            <Button key={target} selected={id === target} onClick={() => act('target', { id: target, revision })}>
              {labels[target]}
            </Button>
          ))}
        </Box>
      )}
      {!!failed && <Box color="bad">Ошибка чтения. Повторите попытку.</Box>}
      {!failed && !programmable && (
        <Box>Пассивная защита. При перегрузке предохранитель перегорает и поглощает один скачок напряжения.</Box>
      )}
      {!!failed && programmable && !blind && (
        <Button mt={1} onClick={() => setBlind(true)}>
          Создать новую запись без чтения
        </Button>
      )}
      {(!failed || blind) && programmable && (
        <>
          {!!machine && !failed && (
            <Stack mb={1}>
              {['Прошивка детали', 'Блок памяти', 'Настройка взята из'].map((title, i) => (
                <Stack.Item key={title} grow basis="33%">
                  <Box backgroundColor="rgba(0,0,0,0.28)" p={1}>
                    <Box color="label" mb={0.5}>
                      {title}
                    </Box>
                    <Box bold color={i === 2 ? 'teal' : 'white'}>
                      {
                        [
                          format(data.local),
                          format(data.override),
                          !data.present ? '—' : data.fromMemory ? 'Блока памяти' : 'Прошивки детали',
                        ][i]
                      }
                    </Box>
                  </Box>
                </Stack.Item>
              ))}
            </Stack>
          )}
          <Box mb={1} color="label">
            {memory ? 'Запись в блок памяти' : 'Локальная прошивка'} ·{' '}
            {blind ? 'данные не считаны' : data.stored ? 'сохранено' : 'заводское значение'}
          </Box>
          <Stack align="center" mb={1}>
            <Stack.Item grow>
              {voltage ? (
                <>
                  <Input width="75px" value={value} onChange={(v) => setValue(v)} /> В (0–240)
                </>
              ) : (
                <Button.Checkbox checked={value === '1'} onClick={() => setValue(value === '1' ? '0' : '1')}>
                  Включено
                </Button.Checkbox>
              )}
            </Stack.Item>
            <Stack.Item>
              <Button color="bad" disabled={!data.stored && !blind} onClick={() => send('clear')}>
                {confirm === 'clear' ? 'Подтвердить' : 'Сбросить'}
              </Button>
            </Stack.Item>
            <Stack.Item>
              <Button
                icon="save"
                color="good"
                disabled={!valid}
                onClick={() => act('write', { revision, value, access, one: Number(one) })}
              >
                Записать
              </Button>
            </Stack.Item>
          </Stack>
          {!valid && <Box color="orange">Введите целое число от 0 до 240.</Box>}
          {id === 'access' && (
            <>
              <Button selected={one} onClick={() => setOne(true)}>
                Любой доступ
              </Button>
              <Button selected={!one} onClick={() => setOne(false)}>
                Все указанные
              </Button>
              <Box height="285px" mt={1}>
                <AccessList
                  accesses={regions}
                  selectedList={access}
                  accessMod={(n) => setAccess(access.includes(n) ? access.filter((a) => a !== n) : [...access, n])}
                  grantAll={() => setAccess(group())}
                  denyAll={() => setAccess([])}
                  grantDep={(r) => setAccess([...new Set([...access, ...group(r)])])}
                  denyDep={(r) => setAccess(access.filter((a) => !group(r).includes(a)))}
                />
              </Box>
            </>
          )}
        </>
      )}
    </Section>
  );
};
