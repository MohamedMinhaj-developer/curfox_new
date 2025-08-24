import 'package:curfox/helpers/colors.dart';

class Constants {
  static final orderKeys = {
    'pickupPending': 'key_5',
    'pickedUp': 'key_6',
    'delivered-pickup': 'key_7',
    'dispatched': 'key_8',
    'dispatchedFromOrigin': 'key_10',
    'receivedAtDestination': 'key_11',
    'deliveryPending': 'key_12',
    'delivered': 'key_13',
    'partiallyDelivered': 'key_14',
    'returned': 'key_15',
    'returnToClient': 'key_20',
    'returnedToClient': 'key_21',
  };

  static final orderStatusMap = {
    'key_5': {
      'name': 'PENDING',
      'color': AppColors.gray['dark'],
      'possibleActions': ['key_6']
    },
    'key_6': {
      'name': 'PICKED UP',
      'color': AppColors.primary,
      'possibleActions': ['key_7','key_8']
    },
    'key_7': {
      'name': 'DELIVERED',
      'color': AppColors.primary,
      'possibleActions': [],
    },
    'key_8': {
      'name': 'DISPATCHED',
      'color': AppColors.red['light'],
      'possibleActions': [],
    },
    'key_10': {
      'name': 'DISPATCH-F-O',
      'color': AppColors.primary,
      'possibleActions': ['key_11'],
    },
    'key_11': {
      'name': 'RECEIVED-D',
      'color': AppColors.cyan['light'],
      'possibleActions': [],
    },
    'key_12': {
      'name': 'PENDING',
      'color': AppColors.gray['dark'],
      'possibleActions': ['key_13','key_14','key_15']
    },
    'key_13': {
      'name': 'DELIVERED',
      'color': AppColors.primary,
      'possibleActions': [],
    },
    'key_14': {
      'name': 'PARTIAL',
      'color': AppColors.orange['light'],
      'possibleActions': [],
    },
    'key_15': {
      'name': 'RETURNED',
      'color': AppColors.red['light'],
      'possibleActions': [],
    },
    'key_20': {
      'name': 'RETURNED',
      'color': AppColors.red['light'],
      'possibleActions': [],
    },
    'key_21': {
      'name': 'RETURNED',
      'color': AppColors.red['light'],
      'possibleActions': [],
    },
  };

  static final financeStatusMap = {
    'f_key_1': {
      'name': 'PENDING',
      'color': AppColors.gray['dark'],
      'possibleActions': ['f_key_2']
    },
    'f_key_2': {
      'name': 'DEPOSITED',
      'color': AppColors.primary,
      'possibleActions': [],
    },
    'f_key_3': {
      'name': 'APPROVED',
      'color': AppColors.cyan['light'],
      'possibleActions': [],
    },
  };

  static final orderRemarkTagMap = {
    'Partial Delivery Reason': {
      'color': AppColors.orange['light'],
    },
    'Return Reason': {
      'color': AppColors.red['light'],
    },
  };

  static final errorMessages = {'CURFOX-ERROR-DEFAULT': 'Something went wrong, please try again!'};
}
