Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450064;
	b=0mrggYcJeEyNEmzFxltjrq0qooj9tCK4pWIM5Z6TeVrv7zUgyFa3nJ3fu0lVI9nURutp
	 uNFEAaY4j/9+ZGsVa06xy1hv3g/xRtk3l5wM3J5HaBMCXl4oXuCHetf8KXxLIPRGNkUzN
	 OgJoed+cvKAHekUQDEIeezaYx6hT6vSIvj2nybYwRnOH0p+Y3I3P8PBDgsqTT6Xch/E/Z
	 h6kaGMrCxgVRXXO0zXtMEoF41Ezfx7rKfJ8VNJg+kFkxnNVQrVvtDY/rRgFlP5qom/g3v
	 ge71ssrOcb6OthjtGC2qVAssRQrhluK33n+wWLZzAJnNNR+TTDEdyifO18YxJof1LLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450064;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=XmfT+PTRh/CFrhGN6aWhXyXdTfkvLDgGeyej8hxBzCU=;
	b=KNdvql7ftmh/jR4woSk2+8YXJ4388nwaK9wkUqAy6STJXDaOE2H95TCjnSqHb4l5L4A1
	 DJhKPRkuDF14OEoUUyDkExfpy+jIQG0BDj1sET242NsL337xM2YP9uG+ElTA2KzpmZ55U
	 QJcCgWs/KAOj9/nnkHJqqySO3mBuuyFkQj0Q0GeeroFxJYQPn0QsG2AF2tudiuLQx5pMC
	 V3sVLzbCjBb3P09jMNeEXxAPfX64eiWTOoqpkt5aGjfLbxLruVeY+KouYtXgqMnavBYh4
	 zfAli6/JyWW11mJYPPt7QIQDEhEI+cqWHvjDtsdbvNuArSdT7sbDUXw3tt2Mx/fyzaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X4+f9B37;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907CF606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 09:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=X4+f9B37
DKIM2-Signature:  i=1; m=1; t=1798450061;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:HwhSVh2Zxgpb5r8iya6tsrf4WApp
   B8rOBunET0Bohe0u2BJk/U8cQD7sIhxfn11ACOgtJiWSZl3Ak8gYOLsjVbm3jamnhv5Luo6ksW7
   LQFwNH7fIthLEjpaC7+seJshiZhB7TIV0kmOb0UvihNaD3pod6f2EwK5FpAEjR9q3vYIqjjIUkO
   QqJYiAqnXXaDzI4yU+gUFkSTjDOSbvox+Ij4kgJjp+fuB/OiM0POf3zKU1HB9H3mIwPPrjiuWQz
   YMD6jszwQHEq+lwY4XPNAKlvjXRxp1CPBWicxrcgum7N0IAFaJ0VJ/f8VRoegObB6WXfofckXEg
   7bJ3m2PbFaRHug==;
Message-Instance:  m=1;
 h=sha256:
   Gkl77GGWvYpF4g10BT09fMCFnYQ0zNTbdzFqE4C/UVs=:
   voVnmg21nSNeqqXtzop6TowqNNaGDsJf0yVRsyuFfYE=,
  sha512:
   MS/TzyVhcC9BJQPybGIOndNyiCFrg1tclZCCaATTZIKcc2wk1SNdyD0KrxXh2yLG0DlxOZ4/fQdMv/2oWgtSYw==:
   8knVUf9/DdHbXSL0EGtKFwFm3agV4Fod36AQXDFJwIrZB/y35gPgJ1EcNlHjRQd42YmHuTbHuVz/bZa0tgoOSw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798450027; x=1799054827; i=markus.elfring@web.de;
	bh=XmfT+PTRh/CFrhGN6aWhXyXdTfkvLDgGeyej8hxBzCU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=X4+f9B37XzciLMnVVrq7xgWhYNaFgBllKjmv1sGRMjThgM48hMxVCGywgRsNW+Y9
	 AdXPDLLjaABtGg/Mpcu3r4Y3pw4aMLfR8l5fmKMnCMxkttEfmkJ5rBfewvwcxNWxQ
	 ziY6wfgcL8Il5/foa9ZuvdCcUfamzPbOtsgVMqcdHE8dLJWYeZPkXv6oyZK3LbOh7
	 CihjR1s1mHYa5CyFFzLhsBYbqZOfmswYLfvTELCFny/342lFO5GD0sNyeXpBKuVE7
	 RtMlD8WRd3BmbAfoHOUhSdCToMYerRf5jlsynEeDzRWCoT5pnWJKaqlMwEtM4T8iq
	 DC8d5f5mghFYltYD/g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N7xaT-1yLcXC2mY7-0161iP; Mon, 28
 Dec 2026 10:27:05 +0100
Message-ID: <7611aa18-3501-4f97-9bd3-3400576102de@web.de>
Date: Mon, 28 Dec 2026 10:27:03 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Sofia Schneider <sofia@schn.dev>, linux-hwmon@vger.kernel.org,
 =?UTF-8?B?R8O8bnRlciBSw7Zjaw==?= <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261226-corsair-icue-link-v1-1-c79d274f3424@schn.dev>
Subject: Re: [PATCH] hwmon: Add Corsair iCUE LINK System Hub driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261226-corsair-icue-link-v1-1-c79d274f3424@schn.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DZEPmm7ANAu6djO5BSnJvnRiQu0YNdZci864Bc6G52FLdNXBIXF
 XGL8rGlBMhrEwB1KTK/Gz0/KaM8MioQhIJiQiWtJlUmHo1ku9/r9d/7Vhf9OBX3ZIdOL5ZI
 AxTL02xhYaFdFPRlvCL4Gs2lbYpExbjqn4XwVktfpOnMbKlofOk5lTlKQDFoCn7Bd3m7cas
 BGl+oanBOffEN6L5Ygqzg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:CUTcjVM/BV8=;c6ZmqbT53r1fWiwtjXS2ocsc03p
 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
 w/bSklM1pehEgU1d2QfohGmVmp5SP6D4F

=E2=80=A6
> +++ b/drivers/hwmon/corsair-icue-link.c
> @@ -0,0 +1,1232 @@
=E2=80=A6
> +static int icue_link_send_command(struct icue_link_device *drvdata, con=
st struct cmd *cmd, u8 *data,
> +				  size_t data_len, u8 *input, size_t input_len)
> +{
=E2=80=A6
> +	spin_lock_irq(&drvdata->wait_input_lock);
> +	drvdata->expected_cmd =3D cmd->bytes[0];
> +	reinit_completion(&drvdata->wait_input);
> +	spin_unlock_irq(&drvdata->wait_input_lock);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irq, &drvdata->wait_input_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L620=
-L622

Regards,
Markus
