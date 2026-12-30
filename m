Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=204.220.183.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669917;
	b=P6kHENzYTldMrhBcmkprRkKTv8DH1F16srRU2ZXDQHaBOHup2BnT4xvVfz05dFVAI5ef
	 uDr/JlrASrwHFLlHBcoe+6lIDFCkqlUJwokmLPamJz45FEZXDIDmqlm+mH5O8KD49LoGa
	 EXwUxR2DpYtNDbmSH7JmdqxFC4hQa+BhvVit4rCr7CQfzNADJXllVVrhi/76vVCQ8BgLk
	 pJUsL7hOfWhPNQTxw0GfOmgP+mEHU28orD15Ufr9/y3RYAkULsI+tEktFXVk3fr8lq+EV
	 CDS5PNqHSkR3523RbA+4EEaq4hthefmqahxo4R2Qkq30yo+HUVPx42dGg4YHI2rmBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669917;
	h=DMARC-Filter:DKIM-Signature:X-Mailgun-Sid:Received:
	 X-Mailgun-Sending-Ip:Sender:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vyCWzD6TYksYammxfdfe7m1biDYww5aMOq0KNIBA27Y=;
	b=FQ+4lz1NHKN1J9PfCEGlNlPu+mojEK63DisVmXL2iTLobzFQUzGfHMqP7JvLKSIepTNu
	 0Qa6IQ8k1dpgYcyKKgefDasFPE4E3Z2zycDyELGYzJ+klhSClfq2fXEBXekMNM0xF6Bd/
	 KkdBxsUe8QXgFZ7neFsREfj4E1plKSano9/0FPJ+F/L8oka+7VatbazLf6KeDyQtZLCvh
	 8qpSNsYXG4QsuFLSttnYOYMVhUsZf9mgT/JwLfEdPLqvFkbG73MFFR0TSMb1yEbYetpnG
	 xfK4uzVCiXK8k+30AB98/sFM7lmsC9EifjbH3Vhv1zdwDvqcAITxuC3jH5NiBFwKE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=equiv.tech;
	spf=pass smtp.mailfrom=equiv.tech;
	dkim=pass header.d=equiv.tech header.i=@equiv.tech header.a=rsa-sha256 header.s=pdk2 header.b=Mn4K0ywS;
	arc=none smtp.remote-ip=204.220.183.25
Received: from k25.k3ae2098.use4.send.mailgun.net (k25.k3ae2098.use4.send.mailgun.net [204.220.183.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2786D606A684
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 22:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2786D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=equiv.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=equiv.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=equiv.tech header.i=@equiv.tech header.a=rsa-sha256 header.s=pdk2 header.b=Mn4K0ywS
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=equiv.tech; q=dns/txt; s=pdk2; t=1798669914; x=1798677114;
 h=In-Reply-To: Content-Type: MIME-Version: References: Message-ID: Subject: Subject: Cc: To: To: From: From: Date: Sender: Sender;
 bh=vyCWzD6TYksYammxfdfe7m1biDYww5aMOq0KNIBA27Y=;
 b=Mn4K0ywSfaamgpdEyu8Qy6Nik92q11p8H2qmLlnokSzvzoTRxZ8XZZTZ5S47+j4pqmIYuiuTnfQatbpukNHJqGjS8C3RE42F22cwrSdJoIPmHZPvEW+b07D4WNLVFVfnqN23Btn3DBGeKShrIxLg++01+8KiDQzBiDIdhnGKM4lNj9uHAK5XXbr29HfwX9wQaORy/s09xGxRBlFXBdd62OXenxTMmI4fpg40EKGgS9phBmBTERd+Cf9HATm+DAgEonhelz7gw4JjWQI6jC/3MO0zcDREf+mkLBc21HmrQDK7Gxoe53R4dVBCO9UCEleRISNuoyYPB1Ac/q7S13kuhw==
X-Mailgun-Sid: WyJkOWUwNSIsImxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZyIsIjkzZDVhYiJd
Received: from mail.equiv.tech (equiv.tech [142.93.28.83]) by
 bfb438a3e3a669280caccd5f832f5aad073a3f8c65a116dac33f0de3eac4afa6 with SMTP id
 6b3586596afd3f6cf0b6b5ec (version=TLS1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256); Wed, 30 Dec 2026 22:31:53 GMT
X-Mailgun-Sending-Ip: 204.220.183.25
Sender: james@equiv.tech
Date: Wed, 30 Dec 2026 14:31:52 -0800
From: James Seo <james@equiv.tech>
To: Armin Wolf <W_Armin@gmx.de>
Cc: sebastian.englbrecht@kabelmail.de, linux@roeck-us.net,
	linux-hwmon@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com, hansg@kernel.org
Subject: Re: [RFC PATCH v3 1/2] platform/x86: hp-wmi: Rework event handling
Message-ID: <azWGWAJezZNYMaJG@equiv.tech>
References: <20261229150337.21311-1-W_Armin@gmx.de>
 <20261229150337.21311-2-W_Armin@gmx.de>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229150337.21311-2-W_Armin@gmx.de>

On Tue, Dec 29, 2026 at 04:02:16PM +0100, Armin Wolf wrote:
> The hp-wmi-sensors and hp-wmi drivers both try to register a legacy
> notify handler for the same event GUID, so only a single driver can
> successfully probe. Introduce a third driver for multiplexing the
> WMI events from said event GUID. This allows both driver to work
> side-by-side.
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>

This looks good overall and I have only nits to pick. I can confirm it works
on real business-class hardware targeted by hp-wmi-sensors. hp-wmi autoloads
as before, does nothing useful, but causes no harm and continues to pick up
and correctly reject what it thinks are hpqBEvnt events. hp-wmi-sensors
autoloads without requiring an entry in /etc/modules-load.d/ and recognizes
HPBIOS_BIOSEvent events even though hp-wmi was also loaded.

Out of curiosity, is this the only known instance of two WMI drivers trying to
bind to the same GUID so far?

> diff --git a/Documentation/hwmon/hp-wmi-sensors.rst b/Documentation/hwmon/hp-wmi-sensors.rst
> index a6bca9aecdde..833983682dbd 100644
> --- a/Documentation/hwmon/hp-wmi-sensors.rst
> +++ b/Documentation/hwmon/hp-wmi-sensors.rst
> @@ -119,10 +119,6 @@ See [#]_ for more details and Managed Object Format (MOF) definitions.
>  Known issues and limitations
>  ============================
>  
> -- If the existing hp-wmi driver for non-business-class HP systems is already
> -  loaded, ``alarm`` attributes will be unavailable even on systems that
> -  support them. This is because the same WMI event GUID used by this driver
> -  for ``alarm`` attributes is used on those systems for e.g. laptop hotkeys.
>  - Dubious sensor hardware and inconsistent BIOS WMI implementations have been
>    observed to cause inaccurate readings and peculiar behavior, such as alarms
>    failing to occur or occurring only once per boot.

Could we also change the document title from "Linux HP WMI Sensors Driver" to
"Kernel driver hp-wmi-sensors" for consistency with the other hwmon drivers?
The change was too trivial on its own.

> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors.c
> index 54550b2ae9c6..3a97b054994f 100644
> --- a/drivers/hwmon/hp-wmi-sensors.c
> +++ b/drivers/hwmon/hp-wmi-sensors.c
> 
>  	err = populate_event_from_wobj(dev, &event, wobj);
> -	if (err) {
> -		dev_warn(dev, "Bad event data (ACPI type %d)\n", wobj->type);
> +	if (err)
>  		goto out_free;
> -	}
>  

I'd like to keep this warning in case there are any really weird machines out
there. Maybe change the format specifier from %d to %u since acpi_object_type
is a u32 (my bad). 

> -	err = wmi_install_notify_handler(HP_WMI_EVENT_GUID,
> -					 hp_wmi_notify, state);
> -	if (err) {
> -		dev_info(dev, "Failed to subscribe to WMI event\n");
> +	if (!hp_wmi_event_device_exists())
>  		return false;
> -	}

Same with this info message, to detect if HPBIOS_BIOSEvent should exist but
comes from a different GUID than 95F24279-4D7B-4334-9387-ACCDC67EF61C on a
particular machine.

> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
> index 2c242b121036..20c8b4295098 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
>  
> +static const struct wmi_device_id hp_wmi_id_table[] = {
> +	{ HPWMI_BIOS_GUID, NULL},
> +	{ HP_WMI_EVENT_GUID, NULL },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(wmi, hp_wmi_id_table);

{ HPWMI_BIOS_GUID, NULL },

