import { addHours, addMinutes, subHours, subMinutes } from 'date-fns';

const addHour = () => {
    return settimeAdded(addHours(timeAdded, 1));
  };

  const addThirtyMinutes = () => {
    return settimeAdded(addMinutes(timeAdded, 30));
  };

  const addTenMinutes = () => {
    return settimeAdded(addMinutes(timeAdded, 10));
  };

  const addFiveMinutes = () => {
    return settimeAdded(addMinutes(timeAdded, 5));
  };

  const subtractHour = () => {
    return settimeAdded(subHours(timeAdded, 1));
  };

  const subtractThirtyMinutes = () => {
    return settimeAdded(subMinutes(timeAdded, 30));
  };

  const subtractTenMinutes = () => {
    return settimeAdded(subMinutes(timeAdded, 10));
  };

  const subtractFiveMinutes = () => {
    return settimeAdded(subMinutes(timeAdded, 5));
  };