Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513380;
	b=Hzuj1EJDbQOG05/N3w09m7TNUhiOLoS72QYjzw6y5IRxi5RJv58XJ4JyozX0+TRqvQmL
	 sMCrkKlDC+r7nmlpANri3fZ6+ryIiMWJpGN9EIeA9zsmlOyDsqEVQe6o8N7QemuRGFrQq
	 rhr8m/TMqRhu1rLrSu6O4eoa8edgNdjDkbfuBOnkoYeHHGOD2+304wd+7EXsPTnNu5gn2
	 K2uaTvMmg/k4Fq49foLwe1CvK5TKNWV7btzhapmz/6sTjYBJiA5O55RiyfCHGk5nTKYD1
	 2m69HOrOTYlB67E7TMd3+uqzGtDcjN+fZm3tFsOxTN9Bw5Fjn79bIvfpcRI6+eYbiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
	b=tgaBnqX0tpH8mPxRdKtLrWELTVp9THQlGE7SmxBl4y6/5tlRQwseBvLAknDw69hOcX44
	 15V8poD1SEtw6qXy3Qv8x4VJCaPf2axc+kewLMVNbEsxz4F9z1ottyNpP4YB0OKFwKisy
	 TiJT/4jNQKRVmaegVWJTRGl30Xpzzs4YVW6UwSOOhI2ZhjfvHZBeN+98WKv0sWiFb672c
	 3prpVXnquLoTySUPRwNdlT4v7pm2+amzbIz8q9HCUgX8UTghH/rW5Ii99gosZeO6VBBu1
	 WsfMy0Oqy+FSqMYPPrqOcqcYSsErt0lYr4OL+1+XHngMpKPihlWHfM1RrdtyuNROh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36747606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 13:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36747606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6DIvZIH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd999df950so6024125e9.3
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 05:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513378; x=1798118178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=T6DIvZIH11/GJnT8n9r4uYcLYiuGebsGilUAIoH6OBUB4uA4+egklQpbTj0fo0qFwv
         oZQDPeacrfFvEVF+x7E5Iq2Q5VxETI9kGcrzotYvI0V1R69XhkfDm8klhao6V4opeSix
         Yy5ad6aGDzVtaY7dNHs7K8duoxEX3X4Xy5UBIooRyGsYlWdQvRPqddSrZ137nwSyyfPW
         E7dUv7r7Lf1bBJS3mJ6lSXOVt6BRswuUQ+T1Qs0+UfQxoLbtQGg5FKpDQRaPkOQYb093
         h7OE+DC2bq5+wSkL+g3KkiyCFZLZEHpocRIH7wk+oXXWMINFvbrshAp7zky0T8xAaUFI
         eHZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513378; x=1798118178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54uboOSCbYpILj3lLLzbR6AP8Y9F5doy9ypq06xlk/A=;
        b=w1AEYaFODRs30p33cliZngh6+mIZbatL2fXa9JaiidUPu2mZbsFpBNik+NnKX/6tQF
         ud/Y5BUNNkLchphswfuINdRk054/vKOx2my3Z6IX2gUqhRMO+EDLT66I0VirlriZFHWJ
         nrbh/N6wbuHyjxVMp+obRg5krTYtSplNNNxl9/wvT6lJnlLL3p0oR5k6nzVyaImAFM6w
         lH1LUR24VuX4YxenD2XqtajvIfRC3u3LleL1BZBGVLCGhjnl9GFhej1fzCWAfi8QO9Yh
         Mr3uss+9TkuDD25MlgMfCCYqa5ZtKNy6CEAkUc16tLYJy41FZbjYkCr9uDjCI2KI5p7b
         BlxA==
X-Forwarded-Encrypted: i=1; AL+hErF+b+6lE0sADURhJnndFmHuReH3fhQ59zrMNe4wa9AMcIdzRGoaGosWl0AXV/n7vRD92DD9gtNF81rgHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGog76pCh+mWR/abhEW6ef4G/Tzj2QQ+fjdECjtcS0Olus7WTom
	PAzdzl/b1XDaaQklUJ3GjVjZqoxy4kVepKZAaGxi7u3DrCg9u4vxovGi
X-Gm-Gg: AZFdTZf7hs/leVX7K0Hs27bWX35qaFesr1Vg3rcMsTFh0vH9H6oxi5MOLCEp/QVHk0T
	u5C8W17wc+LZA61JJPKmLTzF6zJi7Ny6EIQdgkh0JuaF8lMWCYB+u1q7S3zM9gPmcyRF3BW6kPV
	1iCv2kR3EidmDG/nXLoE11JMkCqdP86HYktwoQw7A13g3mB4q+Zx0V8U/ts8srfj/c/hkCUGv5m
	C6CBMjnvj8vYUN4gvTqHuKWKBHNQ79AbfQdnko1ejFXWIprBEAjS86YklHnyJiqldOZfkFvYy0B
	54ia1kar9oulgzi3GUEuh2UuJx+G0shKyLftKGrIhs10JNRRGRFA+6SAixlR0ISFwIlqjTqi0NP
	334ht1f/MJAVK8IQSGE4Q0WCva8rNq9lpCQfhGzhtHIV2Sx8PIWokb489I6Gu3Rw3Fsv02U97Pj
	ceJYDcozi4ttPfoayCW9iDJBxFLvQLN2bgQBvYOyIVjl7nA9UYsKR6aVcLEnuulxsHaxV6g/COP
	LaJ1MDtnAv+vVdVpM+aQa+lISEOYZrEf07CBu4oCKgOt7f9ddl7w148+odATdxKwYQMVIhXA2H8
	WueXHL9hCtJ4gcAI+QPbamL93Ui2iDFoh06KrLkEgEm2bS4ruoArnbllF82cXllfj+ss9vFlT47
	bWywx1yhhSf6r6mvZWrLZYFLjWETuaxo=
X-Received: by 2002:a05:600c:5246:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bd9dee8b68mr35861005e9.0.1797513378347;
        Thu, 17 Dec 2026 05:16:18 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm199797395e9.5.2026.12.17.05.16.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:16:17 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Bartu Alev <bartualev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D. Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 0/7] platform/x86: asus-wmi: expose the firmware fan floor tables
Date: Thu, 17 Dec 2026 13:16:16 +0000
Message-ID: <20261217131616.694807-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
References: <20261101-asus-fan-floors-v4-v1-0-b8d1c31a99a9@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 11/1/26 10:46, Bartu Alev wrote:
>  3. Registration API: floor attributes are added to the existing
>     asus_custom_fan_curve device via devm_hwmon_device_register_with_groups(),
>     matching existing auto_point attributes. The with_info API has no
>     auto_point channel, while hwmon.h marks with_groups deprecated.
>     Is extending the current group acceptable, or would you prefer
>     converting the device to with_info with auto_point attributes carried
>     in extra_groups?

On the with_info question: the other hwmon device in asus-wmi ("asus")
would convert without any trouble. It's just fan1-3_input/label, pwm1,
pwm1-3_enable and temp1_input, all standard attributes, so it wouldn't
need extra_groups. The fan curve device could stay as it is.

I've just done the same conversion for nct6683, and I'm happy to send a
patch for the "asus" device once this series is in, to stay out of your
way. I've got a Vivobook X712DA here to test it on, though it only has
the one fan.

Hans, Ilpo, would you want that, or would you rather leave it alone?

Thanks,
Darren
