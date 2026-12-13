Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166749;
	b=jr4e5DfftGGqI7C15UxRJDzlmo8M5QDaqjo+gup0u3EPT/jaRtetGCyT0doriBzt+XwV
	 iTMY1BNOHreBLTJ2Ee+ZwUmbhLRn61HXhrrd1q3RxcqCfUksDRlHbQlY5K2uZK0kUaPip
	 4ALJuE5FYS0Yq9gs4GTSidScwQt3uNzn6nX9GIoifhBKeryCwuOfE/acUMusELZ8L5ue+
	 qjWeUa02WK45UNCVUBWhlSxLcYcdiItE+TRCrp0xW1ulg3gWpLKrvEr7zkgKLaU8AxgUy
	 0iGUE0+Yx2tKwCgIU/hpia2bkUo4YHe9Np3ulZ1AyUBJT+FX7Y5XjRebJBMrBQX0guA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
	b=MBf2qOpUQQfmVAbMJ0FwXK5oqFFDhtUJm1wQU+xCAB9GxKFqSvl3pLbUymywGjPIheYE
	 82VCo7YUho2ER7yuQGwnBt6tHBQ8obwMsx2gKlaEKZLKV4o95jR779X6/cB7XqenZnPtL
	 o3E3iB6exJDP/NWiUMJNCQykVUIdEX5EHf5OFExPxrMtZyYXorWWl02QvW7Ogj0bOXVK+
	 B6Y6mHS/zOEcoK/mARd3OLMhRMUNg1U4OtNr4zoUnxLiSozpLYX8UqpbkQhJ5RsQdOuHm
	 m0rGAl1y3qjzCk4JMuy6fWerToYG+y30wpCS6CwHarz2QYh19dhkGi2HB0l+SEqnUIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDx6Fh0m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF8D606A32C
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 12:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF8D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDx6Fh0m
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53644ab1f7bso19581251cf.3
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 04:59:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166747; cv=none;
        d=google.com; s=arc-20260327;
        b=DW6L+a9IqBlHqh6xf+wr3SwdeK1Kh0R1N9CDLY6OCJa6kL1vVPFyo9OMhWrCMf+Pzu
         TmGaOnxNi7OMwmJ63T4OYP0B5vO63xYxNlJIKOWv2pKcAMs82P80/hq5KiO8I1eB+dBo
         7cr7Y0fAk+XD4HHGBvFzs+f6szub1RGnXM47r/TMxRQQ4LlLazTyBgz+zxfzua8nTZtz
         3THCX29UIIzTMxP2T9TOCV29md9lS+VoglFmYUAi+X+ss9kRKbn3FT6aWTTCC+lOHNRs
         TFZKfEogKmWcgAsldzNvrrXTCcZaNyqseZ0fN77QT9MW0BTvky54atcUduiN7c3KPwPe
         80fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
        fh=8BOoaSRhyhlvakZYmPhchdISTzX55d5FC883adCj6Ks=;
        b=LnR76Ty8ZUiK7AX2eNcKIlB4Y0VOziKzAbNlWylzi/oqD/SbOwO8JmSAXMkzov2ym/
         ZopMlXlkvSkZMbElT7WTjcokMDZCxj5wPloqGR7CBZ7vpNoLKkJ1UVsMD49r6KHYfdf7
         dIom1B2O+rxqw5A79aegOT8OdFQP366J67n7aNRMebBbeFOhumOyuHJ7jV3qMrXzptJC
         gcpnOUJxPYFt2sHVH+ATYe2CozlfumMudb409UkSr/pzbygEAeo7RHFxhEl+z7ASLcMB
         h4gOyKs5RdAgMYEZvVgSWhJJuHx+GiiayZQ73omSiSPFeMBAjHeTNdbe6c2y4inHlD23
         Zl8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166747; x=1797771547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
        b=dDx6Fh0m0ptmkmimNe2MR8CuVflyCPtT0YUxV//LUOeP6q5/Wt0x7Nrx28dCXDoPtB
         HFb1oUilcvnJHBQWECRcjgnPDVfLMj66PqUsLsQXSZj0cmLygEx+3jCMtDeKtWYb/xqE
         YvyIQvyn2gsrz1xAl13orQ5Y4yAPQtpWsGwJ/DYGsiQT0iD/5zdV1523Y/+jqZ0XC2KC
         1TKpKdCpJGjtfLmhT05dzaYEfI+qanRCGXX/1y23zwsZg7gWs1OQzEZ5xuCp2qE+rJ3B
         wdr2AQc2lKOA30dfq1Pg5QBUASk5z1sZb+unRfCzlop1jVx3SiwQ6T88mZyppVnZdYAT
         wnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166747; x=1797771547;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJV48wxQTPrsWfgZMS0ckkMKzYBpOz5jyERgkipiSWM=;
        b=oqrOacow4Ch6OW5YaekQxhG9Az6Unjm8TRIG2svUoqkW9501NTASG0Y5r8wmd6kxYE
         u9CY/uTDLkeuSOgOechvSZ9gkjd6qeJpr8r6RmAEY7C6S2pfGD/dopN1mNJZG1+BwNWf
         JbzUkJ2XL9ghHK85Dwb75UL69wS3J1NprDefH9Ptf8Fjt8A0QOyRWmHPonFV2inBs8sK
         4dQTRFYXIBaQCEH5u0wafQB1VQ7yAhVnNQl/iAQDEHvcc0vNwcdnBFooQF/WcpD4A3mY
         TFDbx+Mn9XI25yHDIJOkduCNTktEQmoRaeixi/OTWbfF5JRUeGUmk74GueWy3pc3zXMP
         cu8g==
X-Forwarded-Encrypted: i=1; AL+hErH9V8GHefl32i5j1oNHofZ5DqPOuL2WXoJkKhcaZjXmhI/ZLHhFXtBwDAA/XxSbcLVInMgEULhMCe5A7g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/4pwg1DQj5JrfX4D7quBmKMxFfpVG9Z7DJKUWG2uoXJF4tExCX
	B2C1etL6cBB7lg1H/okow+HFcSdxXhIlS8nT6Rky4GKv+gi+hH/N4m914lu002BLi6iSfVtL1x1
	PECod0BXuN+UChNnMxYqlcON5pEZciW6ys1fMMJgPyszU4F0=
X-Gm-Gg: AZFdTZfoSvh55V8jPMVUsxrycKGiNijKtAkw9Z0xDolmKul6zUkMyp3lBbfcjlcTDse
	4hiDQAXBZQ2RVuR2VOqMHY2qoGx/kTk6E1KJ9J+X4CdugdOViLL5bxU6ODCApMYeQkLk16Sp1oD
	3BmkBpn9SNHPtJf0pA//i2gYxkYIwN2oBgA6891fZ6ChBMl1huRef20LRdlAuSBMIDVc4pShZQ+
	EhJhfkxA4Oaic9z2oT76aSPURl9oPI6N3ilcWtcECrQFfnQJlgFes5sjJdwhEG2z6cPWMj8ymfq
	tS0HLaxoSN9zs+aJizUJ5mX05OIizGMCRGkHo/X61Xq5sU3SXF+TUp3nAd/fOFl4dKY8CLQjE0g
	fvHjgvZhFPCdOnJVQ/XDTsMpUi7vU4nmKNx86dtJMN3Uo1nxaHRGZ
X-Received: by 2002:a05:622a:14cd:b0:55b:a8ca:b468 with SMTP id
 d75a77b69052e-55ea9dfbe7amr74623581cf.52.1797166746986; Sun, 13 Dec 2026
 04:59:06 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com> <ax6LQPkMqt4zK7uH@qby-laptop>
In-Reply-To: <ax6LQPkMqt4zK7uH@qby-laptop>
From: =?UTF-8?B?44OE44OQ44Kt?= <tsubakui39@gmail.com>
Date: Sun, 13 Dec 2026 20:58:56 +0800
X-Gm-Features: Aa3M54oLsM9VuILmyUmdc4VmYI-oz7GeXGv6WSWKqld42QVv-JPOqsBbQOkMack
Message-ID: <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mingyou,

Thanks for the review. I've seen others contribute without using their
real names, and "tsubaki39" is what I go by publicly. Does that work,
or would you still prefer a real name in v2?

Mingyou Chen <qby140326@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=
=97=A5=E5=91=A8=E6=97=A5 20:14=E5=86=99=E9=81=93=EF=BC=9A
>
> On 26/12/13 07:30PM, tsubaki39 via B4 Relay wrote:
> > From: tsubaki39 <tsubakui39@gmail.com>
> >
> > On some laptops exposing the Bitland MIFS control GUID, such as the
> > TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
> > implemented and WMAA returns the 32-byte request buffer untouched.
> > Because bitland-mifs-wmi registers a platform_profile handler anyway,
> > reading the profile returns -EIO and gets in the way of another driver
> > providing platform profiles.
> >
> > Factor out bitland_mifs_wmi_invoke() and check at probe time whether
> > GET 0x0800 is echoed back verbatim. If so, skip registering the
> > platform_profile device and AC notifier, and guard the profile
> > notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
> > bitland_notifier_callback() for events it does not handle.
> >
> > Signed-off-by: tsubaki39 <tsubakui39@gmail.com>
> > ---
> >  drivers/platform/x86/bitland-mifs-wmi.c | 102 ++++++++++++++++++++++--=
--------
> >  1 file changed, 72 insertions(+), 30 deletions(-)
> >
> > diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform=
/x86/bitland-mifs-wmi.c
> > index e0f7911faad..a7d79925741 100644
> > --- a/drivers/platform/x86/bitland-mifs-wmi.c
> > +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> > @@ -10,6 +10,7 @@
> >  #include <linux/acpi.h>
> >  #include <linux/array_size.h>
> >  #include <linux/bits.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/container_of.h>
> >  #include <linux/dev_printk.h>
> >  #include <linux/dmi.h>
> > @@ -24,10 +25,12 @@
> >  #include <linux/kernel.h>
> >  #include <linux/leds.h>
> >  #include <linux/module.h>
> > +#include <linux/mutex.h>
> >  #include <linux/notifier.h>
> >  #include <linux/platform_profile.h>
> >  #include <linux/pm.h>
> >  #include <linux/power_supply.h>
> > +#include <linux/slab.h>
> >  #include <linux/stddef.h>
> >  #include <linux/string.h>
> >  #include <linux/sysfs.h>
> > @@ -305,21 +308,28 @@ struct bitland_mifs_wmi_data {
> >       bool profile_saved;
> >  };
> >
> > +static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> > +                                const struct bitland_mifs_input *input=
,
> > +                                struct wmi_buffer *out)
> > +{
> > +     struct wmi_buffer in_buf =3D { .length =3D sizeof(*input), .data =
=3D (void *)input };
> > +
> > +     guard(mutex)(&data->lock);
> > +     return wmidev_invoke_method(data->wdev, 0, 1, &in_buf, out,
> > +                                 sizeof(union bitland_mifs_output_buf)=
);
> > +}
> > +
> >  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
> >                                const struct bitland_mifs_input *input,
> >                                struct bitland_mifs_output_head_rc *outp=
ut)
> >  {
> > -     struct wmi_buffer in_buf =3D { .length =3D sizeof(*input), .data =
=3D (void *)input };
> > -     struct wmi_buffer out_buf =3D { 0 };
> > +     struct wmi_buffer out_buf;
> >       const u8 *payload_data;
> >       __le16 return_code;
> >       __le16 function;
> >       int ret;
> >
> > -     guard(mutex)(&data->lock);
> > -
> > -     ret =3D wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
> > -                                sizeof(union bitland_mifs_output_buf))=
;
> > +     ret =3D bitland_mifs_wmi_invoke(data, input, &out_buf);
> >       if (ret)
> >               return ret;
> >
> > @@ -361,6 +371,24 @@ static int bitland_mifs_wmi_call(struct bitland_mi=
fs_wmi_data *data,
> >       return 0;
> >  }
> >
> > +/* Some firmware leaves the request buffer unchanged for unsupported q=
ueries. */
> > +static bool bitland_mifs_query_echoed(struct bitland_mifs_wmi_data *da=
ta,
> > +                                   enum bitland_mifs_function function=
)
> > +{
> > +     struct bitland_mifs_input input =3D {
> > +             .operation =3D cpu_to_le16(WMI_METHOD_GET),
> > +             .function =3D cpu_to_le16(function),
> > +     };
> > +     struct wmi_buffer out;
> > +
> > +     if (bitland_mifs_wmi_invoke(data, &input, &out))
> > +             return false;
> > +
> > +     void *reply __free(kfree) =3D out.data;
> > +
> > +     return out.length =3D=3D sizeof(input) && !memcmp(reply, &input, =
sizeof(input));
> > +}
> > +
> >  static int laptop_profile_get(struct device *dev,
> >                             enum platform_profile_option *profile)
> >  {
> > @@ -923,23 +951,51 @@ static int bitland_notifier_callback(struct notif=
ier_block *nb,
> >               brightness =3D data;
> >               led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_=
led,
> >                                                         *brightness);
> > -             break;
> > +             return NOTIFY_OK;
> >       case BITLAND_NOTIFY_PLATFORM_PROFILE:
> > +             if (!data_ctx->pp_dev)
> > +                     return NOTIFY_DONE;
> > +
> >               platform_profile_notify(data_ctx->pp_dev);
> > -             break;
> > +             return NOTIFY_OK;
> >       case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
> > -             if (data_ctx->pp_dev)
> > -                     platform_profile_cycle();
> > -             break;
> > +             if (!data_ctx->pp_dev)
> > +                     return NOTIFY_DONE;
> > +
> > +             platform_profile_cycle();
> > +             return NOTIFY_OK;
> >       case BITLAND_NOTIFY_HWMON:
> >               fan_info =3D data;
> >
> >               hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> >                                  hwmon_fan_input, fan_info->channel);
> > -             break;
> > +             return NOTIFY_OK;
> > +     default:
> > +             return NOTIFY_DONE;
> >       }
> > +}
> > +
> > +static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data =
*data)
> > +{
> > +     struct device *dev =3D &data->wdev->dev;
> > +     int ret;
> > +
> > +     if (bitland_mifs_query_echoed(data, WMI_FN_SYSTEM_PER_MODE))
> > +             return 0;
> > +
> > +     data->pp_dev =3D devm_platform_profile_register(dev, DRV_NAME, da=
ta, &laptop_profile_ops);
> > +     if (IS_ERR(data->pp_dev))
> > +             return PTR_ERR(data->pp_dev);
> > +
> > +     if (!bitland_has_battery_entries(data->quirks))
> > +             return 0;
> >
> > -     return NOTIFY_OK;
> > +     data->ac_notifier.notifier_call =3D bitland_ac_notify;
> > +     ret =3D register_acpi_notifier(&data->ac_notifier);
> > +     if (ret)
> > +             return ret;
> > +
> > +     return devm_add_action_or_reset(dev, bitland_ac_notifier_unregist=
er, &data->ac_notifier);
> >  }
> >
> >  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void =
*context)
> > @@ -996,23 +1052,9 @@ static int bitland_mifs_wmi_probe(struct wmi_devi=
ce *wdev, const void *context)
> >       }
> >
> >       /* Register platform profile */
> > -     drv_data->pp_dev =3D devm_platform_profile_register(&wdev->dev, D=
RV_NAME, drv_data,
> > -                                                       &laptop_profile=
_ops);
> > -     if (IS_ERR(drv_data->pp_dev))
> > -             return PTR_ERR(drv_data->pp_dev);
> > -
> > -     if (bitland_has_battery_entries(drv_data->quirks)) {
> > -             drv_data->ac_notifier.notifier_call =3D bitland_ac_notify=
;
> > -             ret =3D register_acpi_notifier(&drv_data->ac_notifier);
> > -             if (ret)
> > -                     return ret;
> > -
> > -             ret =3D devm_add_action_or_reset(&wdev->dev,
> > -                                            bitland_ac_notifier_unregi=
ster,
> > -                                            &drv_data->ac_notifier);
> > -             if (ret)
> > -                     return ret;
> > -     }
> > +     ret =3D bitland_mifs_register_profile(drv_data);
> > +     if (ret)
> > +             return ret;
> >
> >       /* Register hwmon */
> >       drv_data->hwmon_dev =3D devm_hwmon_device_register_with_info(&wde=
v->dev,
> >
> > --
> > 2.56.1
> >
> >
> Hi, the code looks good overall.
> Just one problem: Please use your known identity for your contribution
> https://docs.kernel.org/process/submitting-patches.html#sign-your-work-th=
e-developer-s-certificate-of-origin
>
> With that updated in v2, feel free to include the tag:
>
> Reviewed-by: Mingyou Chen <qby140326@gmail.com>
