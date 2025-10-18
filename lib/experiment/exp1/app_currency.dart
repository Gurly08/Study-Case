import 'package:flutter/material.dart';
import 'package:currency_converter/currency_converter.dart';
import 'package:currency_converter/currency.dart';

class AppCurrency extends StatefulWidget {
  const AppCurrency({super.key});

  @override
  State<AppCurrency> createState() => _AppCurrencyState();
}

class _AppCurrencyState extends State<AppCurrency> {
  final _amountCtrl = TextEditingController(text: '0');

  //–– daftar mata‑uang yang didukung
  final _currencies = <Currency>[
    Currency.thb,
    Currency.jpy,
    Currency.usd,
    Currency.eur,
    Currency.idr,
  ];

  Currency _from = Currency.idr; // default: IDR →
  Currency _to = Currency.thb; //            → THB

  String? _result; // hasil konversi

  /* util kecil untuk menampilkan kode 3‑huruf */
  String _code(Currency c) {
    switch (c) {
      case Currency.thb:
        return 'THB';
      case Currency.jpy:
        return 'JPY';
      case Currency.usd:
        return 'USD';
      case Currency.eur:
        return 'EUR';
      case Currency.idr:
        return 'IDR';
      default:
        return c.name.toUpperCase();
    }
  }

  Future<void> _convert(BuildContext ctx) async {
    final txt = _amountCtrl.text.replaceAll(',', '.');
    final amt = double.tryParse(txt);

    if (amt == null) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Masukkan nominal yang valid')),
      );
      return;
    }

    try {
      final value =
          (await CurrencyConverter.convert(
            from: _from,
            to: _to,
            amount: amt,
            withoutRounding: true,
          ))!;
      setState(() => _result = value.toStringAsFixed(2));
    } catch (e) {
      ScaffoldMessenger.of(
        ctx,
      ).showSnackBar(SnackBar(content: Text('Gagal konversi: $e')));
    }
  }

  /* dropdown builder supaya tidak duplikatif */
  Widget _buildDropdown({
    required Currency value,
    required ValueChanged<Currency?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Currency>(
          value: value,
          items:
              _currencies
                  .map((c) => DropdownMenuItem(value: c, child: Text(_code(c))))
                  .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.teal,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text('Currency Converter',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          ),
        ),
        body: Builder(
          builder: (BuildContext innerContext) {
            return Padding(
              padding: const EdgeInsets.all(18.0),
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    //–– container transparan
                    color: const Color.fromARGB(177, 19, 18, 18),
                    padding: const EdgeInsets.all(24),
                    width: 350,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /* 1. Result box + dropdown target */
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _result == null
                                      ? 'Convert mata uang kamu'
                                      : '$_result ${_code(_to)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            _buildDropdown(
                              value: _to,
                              onChanged: (c) => setState(() => _to = c!),
                            ),
                          ],
                        ),
                                
                        const SizedBox(height: 16),
                                
                        /* 2. Input box + dropdown sumber */
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                style: TextStyle(
                                  color: Colors.white
                                ),
                                controller: _amountCtrl,
                                keyboardType: const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'Nominal',floatingLabelStyle: TextStyle(
                                    color: Colors.white,
                                  ),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            _buildDropdown(
                              value: _from,
                              onChanged: (c) => setState(() => _from = c!),
                            ),
                          ],
                        ),
                                
                        const SizedBox(height: 20),
                                
                        /* 3. Tombol aksi */
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _convert(innerContext),
                            child: const Text('Convert'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
