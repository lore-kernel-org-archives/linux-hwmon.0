Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835678;
	b=CT1LUYi16D/3N7oTNEnh8C2WcWSMir0i9ZzUVLehSdEaueTNNO8Za1Dr+jgFU7jTxN7j
	 QGFlvgjjg1OZ36XFZXx+LSAQnEm8U/xk86IBDYj3rE3kfDO1x2ScYA+MZHVITGMHihcAA
	 ksG4L0neDDNXjBQ8bhNfAAzsxtN+QJdwzi9KSf/gUo3SERJO2+V/ZKYD2WxdLTK6FAxjJ
	 caZ5If8ouNf9SyH7nZ3g/8a9Q2ZaO1UDhrOJVRZwQ48XXGjt8LcvEPxr7eh0s1/KPCvN4
	 DRmsRqnQy5ZI3CVbmnt/eTgIet8nyWXVvUdsYDl2aKBvARCSddl20qHqek44tCapdKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j8bNhMeRpP/G4RwVXMdYaIJ8ze3metqcegHF8/UWnDg=;
	b=gkCc/HMyZaftF9jRuBMGAnxI81zN0GFR5ue1M8SSfAMQcTYS4WyiN2hb39mJlKYDxBKb
	 y7jJcNzy8bGIJUoT9nIbTE3vH7UQwprPvfGi/UmOBaWPL7vXouEQs8C/APcgPE3csm3rw
	 4ZTZu3KDnhy+zTu8Qn0PR9GYqczv7eTMvlaa4nBYJ9JU+hCF9/9CkIt7M/DVKbFTnL+Ou
	 bF+TunfunJ/n7qGflqXPtntSsKpnps/rL36Lbo9Jsybnhst7a+fX3XdtvbhQL0MYvDDNO
	 ypoGD4qhPcd0Wlw+nYjMYWiYFaxMHjgBiKWjSvHGFQECJf5gv70UbzNrX5v9PvOz1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDBTaxR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E95606A688;
	Wed,  9 Dec 2026 17:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FDBTaxR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB28F1F00936;
	Wed,  9 Dec 2026 17:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835678;
	bh=j8bNhMeRpP/G4RwVXMdYaIJ8ze3metqcegHF8/UWnDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FDBTaxR49BfmPIOjr1luEtyEjhfBCEamHVFO8sIUN/SDZUXw/CFehClCwc+H6kIdO
	 XSUTA1ldfD2ebDOLDuvqaV6D/ktRxgmvNeuNw4Y+er6fimSuX8M1uyuP5QcML6s/V0
	 tM+48FRt83Q2QgIgCMDEtFUP02cc98K7r4GnDYav1YiD9pmQol7kjJ5u641zu2OQPm
	 V0pd3uCnw6XJUWzeTU8Faclc+actlu+sOpmm6t0DpWhmth4HCtJfTC3UypE/RwVuyA
	 5K5X5kUgcA7XGvNfN4o/FQhPVJ+fCOwU5bQ6cT1dB+7FJETz53Gnebh3CTLeaOib6X
	 mAHoKsiCYhZtA==
Message-ID: <sashiko-outbox-259217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:01:17 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] regulator: max17135: max17135_vcom_enable() returns -EINVAL
  core sentinel
- [Medium] regulator: max17135: race setting vcom_registered in
  max17135_probe()
- [Medium] regulator: max17135: missing power-down wait in
  max17135_probe()
- [Medium] regulator: max17135: constraint clamp overwrites DVR in
  max17135_probe()
- [Medium] regulator: max17135: unsynchronized POK IRQ races with
  reinit_completion()
- [Low] regulator: max17135_vcom_of_parse() treats 0 uV constraints as
  programmed
- [Low] regulator: max17135_probe() ignores active-low polarity on POK
  IRQ
- [Low] regulator: max17135: max17135_probe() never clears
  MAX17135_CONFIG_SHUTDOWN
--

commit bef848d0dfdf5c7a3958985c54eb0da9db1997d1
Author: Michiel van Beers <michielvanbeers@gmail.com>

regulator: Add Maxim MAX17135 driver

This commit adds a regulator driver for the Maxim MAX17135 E-paper display
PMIC, exposing the display rails as vposneg, the VCOM output as vcom, and
an auxiliary device for the temperature sensor.

> diff --git a/drivers/regulator/max17135.c b/drivers/regulator/max17135.c
> new file mode 100644
> index 0000000000000..4abc4fa78c1bc
> --- /dev/null
> +++ b/drivers/regulator/max17135.c

[ ... ]

> +static irqreturn_t max17135_pok_handler(int irq, void *dev_id)
> +{
> +	struct max17135 *ddata =3D dev_id;
> +
> +	complete(&ddata->pok_done);
> +
> +	return IRQ_HANDLED;
> +}

[ ... ]

> +	reinit_completion(&ddata->pok_done);
> +
> +	ret =3D max17135_set_en(ddata, true);
> +	if (ret)
> +		goto err_off;
> +
> +	wait_for_completion_timeout(&ddata->pok_done,
> +				    msecs_to_jiffies(MAX17135_POK_TIMEOUT_MS));
> +
> +	ret =3D gpiod_get_value_cansleep(ddata->pok_gpio);
> +	if (ret < 0)
> +		goto err_off;
> +	if (!ret) {

[Severity: Medium]
Can max17135_pok_handler() race with reinit_completion(&ddata->pok_done)
here?

CPU0 (enable)                     CPU1 (threaded IRQ)
reinit_completion(&pok_done)      max17135_pok_handler()
max17135_set_en(ddata, true)
                                    complete(&pok_done)  <-- stale edge
wait_for_completion_timeout(...)
  returns immediately
gpiod_get_value_cansleep(pok_gpio)
  returns 0  <-- false -ETIMEDOUT

max17135_probe() leaves the POK IRQ permanently enabled without
IRQF_NO_AUTOEN or synchronize_irq().  A stale rising edge latched before
probe (or after an earlier timeout) can run max17135_pok_handler()
concurrently with the unlocked reinit_completion() (a data race on
pok_done.done) or right after it, waking wait_for_completion_timeout()
while pok_gpio is still 0 and causing a spurious -ETIMEDOUT.

Requesting the IRQ with IRQF_NO_AUTOEN and enabling it only across the
wait, or calling synchronize_irq() before reinit_completion() and looping
on the remaining timeout while pok_gpio is 0, would avoid this.

[ ... ]

> +static int max17135_vcom_enable(struct regulator_dev *rdev)
> +{
> +	struct max17135 *ddata =3D rdev_get_drvdata(rdev);
> +
> +	/* VCOM is panel specific; a default value is not calibrated. */
> +	if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> +		dev_err(ddata->dev, "VCOM is not calibrated\n");
> +		return -EINVAL;
> +	}
> +
> +	return max17135_set_cen(ddata, true);
> +}

[Severity: Medium]
Does returning -EINVAL here collide with the regulator core's sentinel
for regulators without enable control?

drivers/regulator/core.c:set_machine_constraints() {
    ...
	ret =3D _regulator_do_enable(rdev);
	if (ret < 0 && ret !=3D -EINVAL) {
		rdev_err(rdev, "failed to enable: %pe\n", ERR_PTR(ret));
		if (supply_enabled)
			regulator_disable(rdev->supply);
		return ret;
	}
    ...
}

If the DT sets regulator-boot-on or regulator-always-on on an uncalibrated
vcom regulator, set_machine_constraints() ignores -EINVAL, skips disabling
the already-enabled vposneg supply (leaking its enable reference with the
high-voltage rails left on), and for regulator-always-on increments
rdev->use_count while VCOM stays off.

Returning another error code such as -EPERM or -ENODATA avoids this
collision.

[ ... ]

> +static int max17135_vcom_set_voltage_sel(struct regulator_dev *rdev,
> +					 unsigned int selector)
> +{
> +	struct max17135 *ddata =3D rdev_get_drvdata(rdev);
> +	int ret;
> +
> +	ret =3D regulator_set_voltage_sel_regmap(rdev, selector);
> +	if (ret)
> +		return ret;
> +
> +	ddata->vcom_sel =3D selector;
> +
> +	/*
> +	 * While it registers the regulator, the core moves a voltage that is
> +	 * outside a DT range to the nearest end of it. That is not a choice.
> +	 */
> +	if (ddata->vcom_registered)
> +		ddata->vcom_programmed =3D true;
> +
> +	return 0;
> +}

[Severity: Medium]
Can the regulator core's initial range clamp overwrite MAX17135_REG_DVR
and cause a later probe to treat VCOM as calibrated?

When the DT specifies a VCOM range that excludes the uncalibrated default
in MAX17135_REG_DVR (0x7f or 0xff), machine_constraints_voltage() calls
max17135_vcom_set_voltage_sel() during registration.  This writes the
clamped boundary selector to MAX17135_REG_DVR and caches it in
ddata->vcom_sel (which max17135_resume() also restores).

On any later probe without cycling VDD (such as driver rebind or a warm
reboot), max17135_probe() reads back that non-default boundary value, sets
ddata->vcom_calibrated =3D true, and allows max17135_vcom_enable() to drive
VCOM at an uncalibrated voltage.

[ ... ]

> +static int max17135_vcom_of_parse(struct device_node *np,
> +				  const struct regulator_desc *desc,
> +				  struct regulator_config *config)
> +{
> +	struct max17135 *ddata =3D config->driver_data;
> +	u32 min, max;
> +
> +	/* A single voltage in the DT is the calibration of this panel. */
> +	if (!of_property_read_u32(np, "regulator-min-microvolt", &min) &&
> +	    !of_property_read_u32(np, "regulator-max-microvolt", &max) &&
> +	    min =3D=3D max)
> +		ddata->vcom_programmed =3D true;
> +
> +	return 0;
> +}

[Severity: Low]
Should this also check that min is non-zero before setting
ddata->vcom_programmed?

of_get_regulation_constraints() and machine_constraints_voltage() treat
0/0 voltage constraints as unspecified and skip setting the voltage.  If a
DT sets both properties to 0, ddata->vcom_programmed becomes true without
writing MAX17135_REG_DVR, bypassing the uncalibrated-VCOM guard in
max17135_vcom_enable().

[ ... ]

> +	ddata->en_gpio =3D devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW=
);
> +	if (IS_ERR(ddata->en_gpio))
> +		return dev_err_probe(dev, PTR_ERR(ddata->en_gpio),
> +				     "failed to get enable gpio\n");
> +
> +	ddata->cen_gpio =3D devm_gpiod_get_optional(dev, "vcom-ctrl",
> +						  GPIOD_OUT_LOW);

[ ... ]

> +	/* Start with everything off, also after a warm reboot. */
> +	ret =3D regmap_update_bits(ddata->regmap, MAX17135_REG_ENABLE,
> +				 MAX17135_ENABLE_EN | MAX17135_ENABLE_CEN, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to clear enables\n");
> +
> +	ret =3D max17135_write_delays(ddata);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to write delays\n");
> +
> +	ret =3D max17135_read_off_delay(ddata);

[Severity: Medium]
Can clearing EN here without waiting off_delay_ms desynchronize vposneg
state after a warm reboot?

If the display rails were left enabled entering max17135_probe(), POK
remains high while the hardware sequences down over t5..t8 (up to 255 ms).
While POK is still high, max17135_vposneg_is_enabled() returns 1, so an
early regulator_enable(vposneg) in _regulator_enable() skips
max17135_vposneg_enable(), increments rdev->use_count, and leaves EN
deasserted while the rails finish powering down.

Also, requesting en_gpio with GPIOD_OUT_LOW before cen_gpio deasserts EN
before CEN, reversing the CEN-before-EN shutdown order used by
max17135_power_off().

[ ... ]

> +	ret =3D devm_request_threaded_irq(dev, irq, NULL, max17135_pok_handler,
> +					IRQF_TRIGGER_RISING | IRQF_ONESHOT,
> +					"max17135-pok", ddata);

[Severity: Low]
Does hardcoding IRQF_TRIGGER_RISING break when pwr-good-gpios is
configured as GPIO_ACTIVE_LOW?

gpiod_to_irq() does not invert edge trigger flags for active-low
descriptors, while gpiod_get_value_cansleep() returns logical polarity.
On a board with an inverting buffer on POK, max17135_vposneg_enable()
misses the active edge and stalls for the full 400 ms timeout on every
enable.

Checking gpiod_is_active_low(ddata->pok_gpio) to select
IRQF_TRIGGER_FALLING vs IRQF_TRIGGER_RISING would avoid this.

[ ... ]

> +	rdev =3D devm_regulator_register(dev, &max17135_vcom_desc, &config);
> +	if (IS_ERR(rdev))
> +		return dev_err_probe(dev, PTR_ERR(rdev),
> +				     "failed to register vcom\n");
> +
> +	ddata->vcom_registered =3D true;
> +
> +	if (!ddata->vcom_programmed && !ddata->vcom_calibrated)
> +		dev_warn(dev, "VCOM is not calibrated, vcom stays off\n");

[Severity: Medium]
Can a consumer call regulator_set_voltage() on vcom before
ddata->vcom_registered is set to true?

CPU0 (probe)                      CPU1 (consumer)
devm_regulator_register(vcom)
  device_add(&rdev->dev)
                                  regulator_get(vcom)
                                  regulator_set_voltage(vcom, ...)
                                    max17135_vcom_set_voltage_sel()
                                      vcom_registered is false
                                      vcom_programmed stays false
ddata->vcom_registered =3D true
                                  regulator_enable(vcom)
                                    max17135_vcom_enable()  <-- -EINVAL

regulator_register() publishes vcom via device_add() before returning to
max17135_probe().  If a consumer sets VCOM during that window,
max17135_vcom_set_voltage_sel() leaves ddata->vcom_programmed false while
regulator_set_voltage_unlocked() caches the requested range, so later
retries with the same range become no-ops and max17135_vcom_enable() keeps
failing.

In addition, ddata->vcom_registered is written and ddata->vcom_programmed
is read here without holding vcom's rdev->mutex while
max17135_vcom_set_voltage_sel() accesses both under rdev->mutex (a data
race).

[ ... ]

> +static int max17135_suspend(struct device *dev)
> +{
> +	struct max17135 *ddata =3D dev_get_drvdata(dev);
> +
> +	/* This only stops the temperature sensor. */
> +	return regmap_set_bits(ddata->regmap, MAX17135_REG_CONFIG,
> +			       MAX17135_CONFIG_SHUTDOWN);
> +}
> +
> +static int max17135_resume(struct device *dev)
> +{
> +	struct max17135 *ddata =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	/* The chip reloads its NVM presets if it lost power. */
> +	ret =3D max17135_write_delays(ddata);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(ddata->regmap, MAX17135_REG_DVR, 0xff,
> +				 ddata->vcom_sel);
> +	if (ret)
> +		return ret;
> +
> +	return regmap_clear_bits(ddata->regmap, MAX17135_REG_CONFIG,
> +				 MAX17135_CONFIG_SHUTDOWN);
> +}

[Severity: Low]
Should max17135_probe() also clear MAX17135_CONFIG_SHUTDOWN?

max17135_resume() is the only place that clears MAX17135_CONFIG_SHUTDOWN.
If a warm reboot or watchdog reset happens while the system is suspended
with VDD still powered, the temperature sensor remains halted after probe
and max17135_read_temp() returns stale values until the next
suspend/resume or VDD cycle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-max17135-v=
2-0-83c7d4e04dba@gmail.com?part=3D2
