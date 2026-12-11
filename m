Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960400;
	b=c/G4+QCgX1MAkpTzhhG6AOOAYFK9LhSQenncPlqbbEJh0W0I6lgcKu6CqMUzMeVii1TO
	 sm0e1YR274V0ZWFG9W7+diJ/ZbJTOpDHZyhgKalF2eOQJv0UluahI9lUsztzlzf+8tvh5
	 fYX3pS+sbFfD2vKfJX58+NJwxnKTSeIvzY677jzWhUdue+BFz+M656i7s+Kc7Rw/HtydQ
	 EH6UM/lVfm301Qn7s3MLr/onoAgyytKcyQFhAnzzBTx/5zTkqeUgqK47Aqiq36F5M1JtV
	 OXTWO3bLP7AAxjSMLEHmr5MME97wIeeLrJM0Zqwd2lB+peTjx4HZxXUa+4D8E/YU2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960400;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:X-Mailer:Content-Type:
	 Content-Transfer-Encoding;
	bh=N0qeZ4tHHXepm24FBK6Jog6O0y/9x8wqCHTctaClDpA=;
	b=lBQqaaDlU8gZtRTCxB1NY/+gHT0rEFHwDQPASBUvA91nT/9loBf+RMD+e0TnaDXUMsx5
	 BRG6LTNx5EOZtaddemtZ22BjRklpG2ZfOgnp0vYGo8u/S1sMR/atS7hGDzyjIaEiIc85D
	 Df/i35Euiqba4QQgTRQW+VRigquSM7CofE23ONTJp1rNDibYhgb6Kykut96VYT6rejAHt
	 BI2KnnVoyd5R+EFb6Gw2PHtiH5qngYTrn1EK8EutCirU3hG/lUpXZEJOdegoO68JZ2zPR
	 1aELrIOU2kBBTlCnvHLElKn2Vyjph+0SyAIUPFzONQVOdnTYMli97Q7wU0xC+X04PxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xx+KfAI6;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE980606A31D;
	Fri, 11 Dec 2026 03:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE980606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xx+KfAI6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796960396; bh=N0qeZ4tHHXepm24FBK6Jog6O0y/9x8wqCHTctaClDpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xx+KfAI6MJMvCNcj6gvZqIVjkJMlp+ssza9HQTRw/afJQle7es3l9/3LlSu9HgYy1
	 3nWERqN3FUAYM/e8B/I4ELAyeYv0EmL8wtrk44w3yvlaHFsemAtMErzumpUsGRdbEv
	 3/mpu862VoMehk2lWLdizPZ7E0WwWXdZCAXeFxJ8=
Received: from archlinux.localdomain ([220.189.230.34])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 9F6854FD; Fri, 11 Dec 2026 11:39:54 +0800
X-QQ-mid: xmsmtpt1796960394tofyvroip
Message-ID: <tencent_7D5CD8CF7F8B643DF086639ADA8167EB3D06@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3JuglNBq6ajLJDTYNk5nO4aLUHgxy1MIzgw3IB7E0aasK1k0wtpQ9
	 O0AEatPTRd3qGPcPmuLf7vO1TNrWX2P60u/s5DvJ6ny3rfeReGHevv9PzghSIznGhgof0uwZsvOI
	 ZGr9ukUQ+2lqWf0moZUpw0a0IamD9gpF3Kl/QBhWqCQGbaDN5JM1MavQEyEJkWSGQROyBAAJuplB
	 TLTY+2NeGKscVQI1eMFxSY5EXcp7JMGPmVVGKvsKBXTvYMX5OkyE74oppNzDfTdX1ua9xDRx/yur
	 ihcgZmm9JarDq/LdZF2zXE5o/cv2xwc8r+Fesh6U7KqSijhlI3YDmeoHIAeEVfh8IzUwlu2YjHFn
	 VwX1ckfpCN9mCoVSPBVP6qu4Dy4LidutXg0zjCQgWDt+y/z8qCCRgYcXXZQAFrxVsq5VIulxSbMH
	 nN2SRMlYPf8lNOjuTTCwczWho2rKEv0wApK8qGGXPcugARYbr9av877A1JDDqLOxtqBIdW8c3tey
	 5MQW74XeRi3GoF2UI8ShfeUb41I+hOqqGDDwLRB3M6EgEafo+qecdXWA1z1hELYcOZIltdkmOb8V
	 dHW6PoVTf/kz6uIW5IDxFTxRvWV7XzKHJXqW4sd7G9uq1jKgBMuBTjhkoYv73YFhDzatZEtTz5su
	 WIM0zhxBiP8jCoU0ZMBebgXo7SB0yiEtlvVojvzgmWOHoUCcycqKN+QiJ5iFKxx4j/ElIK4hXj2x
	 pz9ORqMHVK3+hSWGOfyp5UEoLlJihJaK7dlGONUgvdX8WfJHHwqBJ4VrM3j9aCk1fCh0a9N3VY/e
	 tqYf+oeJpMA8DJ0V8gcLN4XLn9zuYRG1lkoDwy3usxTqq+d74W9lrQxKXgq/54FjShxeXow7BPhj
	 AShLnXATEAKTl0kTpETs+rABy+BHhUHP5fotOybH0rJnvjQ3G/p1kBBa6WAPecfGo7Qhj4AEDcuy
	 cJ4lv5ii3t7Cs1gxClv5iJdyhtlM3a+/+1sw750YCNw5TBo3GNW8w1c/Az7nwNEzyPeBlnJ95aho
	 rQEOMBNcXmuWikniuMeFnv8nwxwluXdHifpPKnqrju8GkeKNbD
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Miao Tianzhong <3514767322@qq.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maxwell Doose <maxwell@maxwelld.cc>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Miao Tianzhong <3514767322@qq.com>
Subject:
 Re: [PATCH 1/2] hwmon: (pcf8591) convert to hwmon_device_register_with_info()
Date: Fri, 11 Dec 2026 11:40:44 +0800
X-OQ-MSGID: <179696044411.231.11419157757629548199@qq.com>
In-Reply-To: <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
References: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: send_reply.py
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Guenter,

On Thu, Dec 10, 2026 at 11:04:48AM -0800, Guenter Roeck wrote:
> Do you have a hardware monitoring use case for this chip ? It is a pure
> A/D converter which should really reside in iio. ...
> I would very much prefer a rewrite as IIO driver if that is possible,
> and declare the hwmon driver as deprecated / to be removed.

I use the PCF8591 on an Orange Pi Zero 2 to read analog sensors
(thermistor, light sensor, potentiometer) and drive a setpoint through
its DAC, so I agree that IIO is the right place for it.

I already have an IIO driver working locally: four voltage channels, one
output voltage channel, the input mode selected by a nxp,input-mode
property and an optional vref-supply. I tested it on the board and I am
about to send the series. I can follow up with a patch that marks the
hwmon driver as deprecated.

Max offered to do the rewrite as well; I am replying to him so that we
do not duplicate the work.

Thanks,
Miao Tianzhong

