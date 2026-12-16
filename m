Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400804;
	b=inxH5tKB948w1Eari6inRsUcF3o3AkzCKjXCfxRtnn6vDZWVcc8ivrDiaRpGpZVZIncG
	 29dyGVaDpOMHQp/6g6lpaIq7vAgsaru6euEl+cHKqwRZRm8RgWA13bE+3i8cRNAjRjZBk
	 VF5FxMN8pgizMhike4Jv45nfdT0D+zItFvtj2dMCeaiSZleKGNGVR664XJicchBGfTQa/
	 EDzmrcVD5r4QGpTbOR82HuW3/8nKfVkL21IBusUDKnoPI13gyvndmR39952xz3ylATjHm
	 E0dQpOKz57MSL3ccbVJtcYckgp90wNASjx1vTifdhD2bIhNUkwXBFDXxXAQPIF1pEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2jLhiiyVXAkfm30ROY5KOaOw4KJ0tVNX2TV2Jal/Kq8=;
	b=q2zTU7W2Arq1FraWFy22oUVUpQGPeOpfMzXiXoFPNlccSCsnBmgrAZyPJAujoeTIq1Ob
	 5G2w/xZeFgQfIx78qq3YaVmESoHhSmIU4iebOFAc7VQAT98xCGv5g06DqGx7cBQBLnc3a
	 +0qUnt41rrLW0AjBLgCVPPphTM+wCB0U668widYaPtqwFKEiQLcLmItD2Z15PaSXsR3wR
	 eakNi4UFb1HnG9DAMqW55FOMNZFgpi/em+bWQLbzoVoYy6lGvnmwyONHUYcilJrEQsJcg
	 fl/h3se2aSSf4k0yNLY4mPvloNat8K8yA53B5Afot/SO9wyBZYQqv/WqD1qa2hsBlDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+D09K71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0DE606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+D09K71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED211F00936;
	Wed, 16 Dec 2026 06:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400803;
	bh=2jLhiiyVXAkfm30ROY5KOaOw4KJ0tVNX2TV2Jal/Kq8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+D09K71MVvn93HBJDx89NkkNqjMB/dIgs9IhyZlB7t7dyBJbb1H3O+9mklAqU8og
	 plHGlnPXSn8N1LHcrB5V24gkERgSAsmx46U7jsJRzas5qYET6ZU+SZG6OuQ2rOZaH6
	 P/GhfIER3bSZWrow4KO9uhyBFls03yIUf7bT4FMvhdbdQfm4W2gXXGTLcNL9jlTpS6
	 lcIDzgtG37dDZWa8oRZxc6GzHBJBv7df/SrFEbTjL08a/TNSln2WBtoZN23GGqI5Ef
	 dgFQfJ32eYnxmSfmwn0/fT6NFiLL0ePMEBxPDX9uKHVhyUpeb/5j4j+/skKEJ0Genz
	 i+6YsXgoOLk4w==
Message-ID: <sashiko-outbox-272233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/5] platform/x86: huawei-wmi: reorder probe and
 error cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216053053.22756-2-denis@mfthesun.ru>
References: <20261216053053.22756-1-denis@mfthesun.ru>
 <20261216053053.22756-2-denis@mfthesun.ru>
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
Date: Wed, 16 Dec 2026 06:00:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: huawei-wmi: TOCTOU on wmi_has_guid() skips
  probe error cleanup
--

commit b21d18f5ccd8d020943c49d666e662b5d80ee6b8
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: reorder probe and error cleanup

This commit moves HWMI_METHOD_GUID feature initialization ahead of WMI
event input setup in huawei_wmi_probe() and adds an err_input cleanup
path to tear down initialized features and handlers on failure.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 96ee9a97c9b8f..ce11ddefac688 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -899,28 +899,43 @@ static int huawei_wmi_probe(struct platform_device =
*pdev)
>  	platform_set_drvdata(pdev, huawei_wmi);
>  	huawei_wmi->dev =3D &pdev->dev;
> =20
> +	if (wmi_has_guid(HWMI_METHOD_GUID)) {
> +		mutex_init(&huawei_wmi->wmi_lock);
> +
> +		huawei_wmi_leds_setup(&pdev->dev);
> +		huawei_wmi_fn_lock_setup(&pdev->dev);
> +		huawei_wmi_battery_setup(&pdev->dev);
> +		huawei_wmi_debugfs_setup(&pdev->dev);
> +	}
> +
>  	while (*guid->guid_string) {
>  		if (wmi_has_guid(guid->guid_string)) {
>  			err =3D huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
>  			if (err) {
>  				dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_stri=
ng);
> -				return err;
> +				goto err_input;
>  			}
>  		}
> =20
>  		guid++;
>  	}
> =20
> -	if (wmi_has_guid(HWMI_METHOD_GUID)) {
> -		mutex_init(&huawei_wmi->wmi_lock);
> +	return 0;
> =20
> -		huawei_wmi_leds_setup(&pdev->dev);
> -		huawei_wmi_fn_lock_setup(&pdev->dev);
> -		huawei_wmi_battery_setup(&pdev->dev);
> -		huawei_wmi_debugfs_setup(&pdev->dev);
> +err_input:
> +	while (guid > huawei_wmi_events_id_table) {
> +		guid--;
> +		if (wmi_has_guid(guid->guid_string))
> +			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
>  	}
> =20
> -	return 0;
> +	if (wmi_has_guid(HWMI_METHOD_GUID)) {
> +		huawei_wmi_debugfs_exit(&pdev->dev);
> +		huawei_wmi_battery_exit(&pdev->dev);
> +		huawei_wmi_fn_lock_exit(&pdev->dev);
> +	}

[Severity: Medium]
Can re-checking wmi_has_guid(HWMI_METHOD_GUID) on the err_input path skip
tearing down the debugfs entries, sysfs attributes, and
huawei_wmi_battery_hook?

wmi_has_guid() only does a transient lookup and drops the device
reference immediately.  If acpi-wmi is unbound via sysfs in parallel,
acpi_wmi_remove() unregisters all WMI child devices, causing
wmi_install_notify_handler() to fail and the cleanup check to see false:

CPU0                                  CPU1
huawei_wmi_probe()
  wmi_has_guid(HWMI_METHOD_GUID) -> true
  huawei_wmi_battery_setup()
  huawei_wmi_debugfs_setup()
  wmi_has_guid(event_guid) -> true
                                      acpi_wmi_remove()
                                        wmi_remove_device(...)
  huawei_wmi_input_setup()
    wmi_install_notify_handler() -> AE_ERROR
  goto err_input
  wmi_has_guid(HWMI_METHOD_GUID) -> false  <-- skips teardown

Because probe then fails and leaves pdev unbound, huawei_wmi_remove()
will never run.  huawei_wmi_battery_hook stays on battery_hook_list and
the debugfs entries remain live, leading to a use-after-free on module
unload.

Recording whether HWMI_METHOD_GUID setup ran in a local bool would keep
the unwind path consistent with what was actually initialized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053053.2275=
6-1-denis@mfthesun.ru?part=3D1
