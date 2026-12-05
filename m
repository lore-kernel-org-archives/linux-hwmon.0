Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796469405;
	b=iqYddX+Who2YFPC3RpX853A4H6Y15FwHb6dPjTtRd7gGWdXVMiT1X/1oqy7+R29ntkjG
	 sa7EogGxLmuVEE3+vE15MwaBuwJNEThRYJgj42sV/M/Mg9iEKUY1vy7tvWJYVlr0/4ii4
	 GQQ5Eiy4a4kOlB3IfWKWe0EHa+NFdOPlg55IXMQPV9WaXxKWMcB4nAOhlQvPCKg2iibsw
	 dgGmQUmuuDC2iaxWMb+LP+noQy/SGFXyi/veWCkG0ZlK6b5WUThlTUdMmTxyO8L+Rsqjo
	 F5NCY+c8g2JbUmyZiDW40+5Jdf7r6xf4fipmw4Gzs/YMRNxfuJrs8RBSn6yXPft9TIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796469405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+AMGONJg5z8f/ik66qOgtvj2voSJQ+3htE0v1GTJrM=;
	b=2cqPeTm6B7BQX9vi8dFZ0cIOoAQZCCJk8VuFZmGWED2yCOYSfTLM3GM/QowvJKBb/n8N
	 TFBNwe056fzIIkcW7wFSRObNbdYaZuDP/H1c8TAMWnT2wuPhsa1HoB5Xff6VVFq9qJMjQ
	 qbuZkqaXKnYkM51+jkVGOezOqPPDNUa/2MOiF1nP9S4zwtZEULEbJsjAJtdcfXE91XFSf
	 MiMc/oqu4XnlC84yMCLTTjfWqUNP0Q6CjaxasTsoA+Zw22RQsxXeIpnUqpNZo4wh3oLnQ
	 oTLQR4UqhL3N+yQbTzonTu5RE/spxPnaaxfIYjW/g1S62Zs4r1mhYOvGY+lUYpYfLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=id7iIAGY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B190606A322
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 11:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B190606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=id7iIAGY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so11046025e9.1
        for <linux-hwmon@vger.kernel.org>; Sat, 05 Dec 2026 03:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796469403; x=1797074203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+AMGONJg5z8f/ik66qOgtvj2voSJQ+3htE0v1GTJrM=;
        b=id7iIAGY7WNPpgI8iYah3XWpQMqHDXIO0sgfQ4W4GiJG5aQewlSO3/q1wV6iUiRWy3
         cc273qRaiure6/aZ7KzIZQQz2j942X7S38zzu79oE1UxrZVlOivHpuv1lp0Vl8bNbWAM
         s4OzElWE30UaqUu5OeBuRq7U2pt81wrNkyoY/qlSBpUx5lNIvjYiLPMfi4/3xJHNbcru
         PxCownPWlhBgiAPh/uvYIKiCEgLMMc9OWKpTXRHYUYytYJfGDIbik00PZKJkv1laNo+G
         +KYeJBhCGsiKskL1lJGQ+TfeX1NYz6LTGBjefjv+y09nZ0N18zPRuzDsq/bIuL0IYJHQ
         nP7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796469403; x=1797074203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+AMGONJg5z8f/ik66qOgtvj2voSJQ+3htE0v1GTJrM=;
        b=C5T3xREa2IqlbybAue0SiitIN2j3rqrGPqMC+v5QnnwjqC4MyzAoVXrU4IvlWw43Fv
         w8xb9S1YwOVYbJpc1qsCo4bJLPjMhswapFokXpbrKDXHNAPrdLxuoKHboIwVyCGu7hLG
         lLaUotFAYxII0/fFpRfuGJGFgGu/18N4gz7LAZltdAO6LQhXPhVM/g/AKrzkJRhziVKk
         uLWmi2cAwqowK56+Vl6qompHDAH4GBSkZnqIffaSt0HkOP23jKfp6wcUywxo3t4aUffC
         fYK7SAfYc3UzDt8DiT7Uul/IKagESYP5+R+cbrZK8pDNEGXyEYefG18Vk5EQQWd4X4s5
         12mQ==
X-Forwarded-Encrypted: i=1; AL+hErF+soDiughweB20Y3GPtJYrpIqbL06VFANQhNSn0oZaAzEB/m4Q5j+hUhuMdJAOgtD3VNIL1Zo70zhDDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9KLXIdL6z36lbDbj/WEdDE0f0LTRcw33H5azn05apCyBWDwuyo
	8eJdfISHgEbguRkJ/IxnOlBbysemPt9gQx/iZyTaR1kJ9WU0LJ0qeWQw
X-Gm-Gg: AZFdTZegKVFoOyM4//Z5ojdaf6rjZ2kaLk7oVGwcK2FJxCGnPC6Rd1QnrefkQatLRGo
	R1OoVj0et+fQWiG9UenE+DaKL0VYbHSQH7WLn3Ejp2cLwTPXBSZW3adN1fNMWXDXbHdfslHO6JW
	k5eMXPpMayiOmkHT6nArsqsHD2v+lw2DyNQbHsFvoAjmsyjPhYBEA+wTyQusoc/QGs+Xg57zgBa
	faxj4VtSm+LEY2f0cnCb/oNhJHZV2CXgK20qNxGedrYtVIG4/uay8TTGsoQy3J5JtomVXpfmant
	lxDqwJZYan1H3ykSci+jjEKCair5vRH4dGgdtOH/RcmEdiVGPXyAeEk9G9DyY09drHySEbIyhUp
	47J9lvhk45oWTMH1h5/ZKqE37N3O3Kh2dJd9oq4NRaFooqXgrAHsb/3CVn+ougoi3/esjWJUFky
	/ff6S42p6FVjv/E4UqxFyAQP4IXG1XcEnTHki9GMgo9yGlL0SVE+8aIUUofbFHi5HujbSwPSlP8
	1ls94nJnc7zxDVSueTTCY6JOeRMiNPRj/kmj9vuIvOOTRuQMoF1tADaUqgyG633dqTf95uESlzB
	TXYNirkPS25p8wFnVBJ1vZ8rEnpLN30=
X-Received: by 2002:a05:600c:8b46:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bbeb8bdaa7mr95353635e9.10.1796469403326;
        Sat, 05 Dec 2026 03:16:43 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm117325075e9.3.2026.12.05.03.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:16:43 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: jm5905938@gmail.com
Cc: linux@roeck-us.net,
	linux-hwmon@vger.kernel.org,
	sashiko-bot@kernel.org,
	bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] hwmon: (coretemp) Fix missing sensors with uneven core counts
Date: Sat,  5 Dec 2026 14:16:22 +0300
Message-ID: <20261205111622.100456-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
References: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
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

On Sat, Dec 05, 2026 at 05:12:43PM +1100, Aveline Noir wrote:
> v2: Use kvzalloc_objs() as Guenter suggested, and state the exact
> condition in the commit message. Kept Asaf's tags since the allocation
> change is small.

Since the code changed, I retested v2.

With your QEMU command line, package 1 gets Core 0 and Core 1, and no
"Adding Core" error is logged.

On the i7-14700F, 30 hotplug rounds (cpu2/cpu3 and cpu16) and 20
rmmod/insmod rounds, with a loop reading all coretemp sysfs files in
the background, gave 21/21 temperature inputs and no warnings in dmesg.
The array is small on this machine, so the vmalloc fallback was not
exercised.

The allocation and both kfree() calls on core_data are converted.
My tags still stand.

Thanks,
Asaf
