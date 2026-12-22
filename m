Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797967372;
	b=Q8WPNYxyCKAeDDvCesX5O97Fcski69R8Fnyx/eaQWyA8c0a5sXh4H7eZLTLLfy7Snjxx
	 i9T11Rc24XvunCKm8AF5rD9ucrW3/sYaw7DN4nmYJLqql3MghzP8XHyCvwdSWpswirCO5
	 9pdj7u9dn//H+AJHFCYiceLl4pjfcLICQ9kZ6ya3Ym1zXhI4rF1K/TaYea80Y9X7+fJrH
	 6VG7VwlYNUO/4fPoS4QmtEfeF69QLUhQth7bhA1CZRvuXL9ry6jKq/A8AICJQyQbJgROP
	 20UHgGxQ5hFBFG+C1WkTTlg8MlrdKw/2qiNFVopvTIBb8WNA4ZYLgBjlHusKYrsOCmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
	b=Iyc/4kmFZ3HvmF0ndS1BByqCJt6hOBIS/Gu19h/iwFSvtmFc8gDsaG0IEPbmqwDqEdpK
	 zcAidr+bheGktY+ZztzSejFoaLsUPjNzs51wfjJw0luT0Sz3VJ5+B2s5J+c3I9w8qJEh5
	 +iGrplbOljahCfublNpzqU7fBRQp0kwmY09JeUTUjo5q7jh/+X56sK+Zhf82isdpMrMMn
	 OxLE2tHeHbZEBVaJ1gxKIEL2xUQcK9mNgMh+o9ewWYoXDkcrHn8uB1gUWH4nKzFe6EU1U
	 tWdTqlQ6aASF/EIaaoR8cTaWMlw+l1hcYMKumrTUmy44jA0VKpHFs/MVDz7V4YZyNkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqFCp9JU;
	arc=fail smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4A2606A333
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 19:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4A2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqFCp9JU
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681ead3b7d8so1092168d50.3
        for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 11:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797967371; cv=none;
        d=google.com; s=arc-20260327;
        b=SzTe/GaEPuMHsZK/KVfQCITvNKEJeVCma4uClEzap6L2iZTGxgcNvNWejXVpffnRRv
         dJBZA/DAy0Sb/YI7NKWm7UTx33IQfSlOZSTB1hfmViuCEoI2+DjS82oxit8VpZZlfvPa
         7Da+pvEmUkrTfeP9DFp5Y7LhsK4zvOx3KxwxrKhJNuSe3xr7upPwzaYUU94L7lhVyvPX
         26cSZXEhtgTXOqVvjHIJkPLNvuR2ytCe+kcFFw935wQVTH3oWwvHAuWFRnT9+JkvZObG
         HM/MBEHIgapp9MqXY3dT0kmn3Z92qYbJG40MBKxtwZXX76XozVgbYZVDEcr5VJKpSo9m
         LD0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
        fh=0hdvEPJRino8wRvGrrw1gATkOs6ExpSix2L2F38xNVA=;
        b=KB1r2EwOeg7sUNHJ5CDhkb/fu9xn04L1I0NGR8IWYDcWSQjR36y+ysKrngqSfQSxYn
         VBq5fUXGz5A4zNVZhCyV0b0OSy1pcJKdEVSFfk0qwmj0AgN5jnCzk2HERgGwx89hSVJm
         IVp9qwSW5jtcrcRIqniqqtGO8BUKXobbKhvsA2gpyMUQy4qIkcfUT82YDxVeG8x5UU+9
         gVzS/GlrPCSmVaP1P3lEWoREZZh/zsSfi5V3W70w2c0qZMB6q0tQTw9EC0TRtmG4cv1E
         MdnoLwx4uLryh1mapmJE1JDLij+5TLJLPfxgqH4vnI/165Ja/hWvD6zGOQV3CG+PsDMZ
         Rh7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967371; x=1798572171; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
        b=iqFCp9JUvg6pFi74RsTlFDSeyDUUvwAfmReOuqt4NvltzY8OkPNOB1qPN/EDIor1RF
         T3lcNKvI3Ve+vPsIynYhOyZRnrDJ735vWljuPsAA//KCXqVhNwefBQaHStvjWB1JUX3R
         IVmyLsUxAAFz72rebGc4d/9K60MPLGNZqTloPvlsua18tZB0bH1AnYIJfdZpUdUGAzIL
         LPhzjATIyBSkgoZIsDwFxDXjYwpnEX89cNZNJ2LATjk3P51OTl5hjsaD4muuozte8k4a
         13wXKl0oewvJclSKhtoCMxbgdzgbCvaiVlkSfV81Mmkzw02UyOKSiezXtARaxby16GV/
         OknQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967371; x=1798572171;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mwRdOQE2uSXL2Kcw77SOegvfrolu/GYHZhGtdhqu11Q=;
        b=QVpzUz8LUEZz9wQz9JsPf29sJ5qZJqWJVrRj/WhE1c5PB+YfdtvkQkCP/yipFgs9ze
         ieQ6ZBLP9Dz/E/X3XOdxtbrp8MFVdtsfbsjWQi/Zm+cE3GUNHJD2wBnZwvlsvvruTlFX
         xf1mhdpZQdyiUuErIwZulIRWtrfceCGk2f/fnxAWl0ysCR3j0ZmAmwd0bb+TaLyBQtQO
         sTIWcTsQfjSJGsDLM3NL5JUyk9/A09ACNtavaFVASRJqQnkMZdQajY5Rd8beqGj/xIrV
         MJS9CJDr4QqSRDJMDd0AWFSl3vbC29uqiFERPqvFqQKc10VKSOYpNh0JTHFNofCZfjjx
         i1BQ==
X-Gm-Message-State: AB4q+uFYF2CYcZVruogWIWQG2d3K+EczNdK/bI66o5bBhs+IniieNT0j
	5XMnrOL6maSSzWhCE34h18geO8j3wyu+w4eolgPs1qfRypobn15uKZe8+f6GTuYIdjm3fVoJ8Yp
	o1V8H6uVnm66XPYgjBuo65SMvby5VwF5ZqpBKcvo=
X-Gm-Gg: AZFdTZfP885MZX3LJHxJ8DooNlanGZKCRJX4yiRTsoL5kue9GyObxGVm/P6d8WcKP+Q
	bUVVuWjHPhCqHpzq7IlGFxPW3CIbPwZ63ZTGByqYeR+QtoPX1iZj8Nsnl5+24lSjwePEPB/lwGF
	xivmHSt0T9xVLwM0n7Ie8Mxks9/OAYjkjnJSha0TzsR7dBZcCNXJFeYHZ2/mioFVGt4bFrF7WjL
	LUIKnTsxUWmkz6h0/P2+7wtp0Ib0iQ22DMGgAQDzvereRAOqVwvx1stNYZNFUCRk2E7kDHOREml
	4k7bjpmuuRGwiPz7QOj2Jto3JZFey3Cu41NvE8Zcl6UCs/TtvunhKfWz/+YCbHGhAW/c0wSM93N
	jgtsWxEQzL2/MBWzCgq9QofFKPrp6xQxZo5LmYA7pbUnxY0Rxp+tpg6fKR4ZU0W6+Nl+zmIZEKe
	Hk0M63ygWZOkXhjKtRRkc/ywHEg0niTAMNiU03UNvuQOQ=
X-Received: by 2002:a05:690e:4010:b0:682:165f:ce09 with SMTP id
 956f58d0204a3-682165fd18cmr575331d50.24.1797967371225; Tue, 22 Dec 2026
 11:22:51 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <sashiko-outbox-284865@kernel.org>
In-Reply-To: <sashiko-outbox-284865@kernel.org>
From: Vegard Hagen <veghag@gmail.com>
Date: Tue, 22 Dec 2026 20:22:39 +0100
X-Gm-Features: Aa3M54rvqnP1bHeSfHIsWs214ffUMfXIXCwYtp8QMR5ubldosGsvD3ZE9_yHakg
Message-ID: <CAP-OWdrLACFF+7C_JeWbb-QF1diuU-7S2-eWt-rOH-dwLuoUMA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Since this patch carries Fixes: and Cc: stable@vger.kernel.org, it cannot
> rely on an unmerged series to close this gap.  Bracketing get_temp_type()
> in it87_temp_is_visible() with it87_lock() and it87_unlock() (or caching
> the initial sensor types before it87_end_access()) would handle both.

You are right, a fix for stable should not depend on another series.
I will send a v2 that takes the lock in it87_temp_is_visible() in a
separate patch before this one.

Vegard
