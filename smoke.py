from scienceworld import ScienceWorldEnv

env = ScienceWorldEnv()
try:
    env.load('task-2a-test-conductivity', 412, 'easy', False)
    observation, _ = env.reset()
    assert observation
    observation, _, done, _ = env.step('look around')
    assert observation and not done
finally:
    env.close()
