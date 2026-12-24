Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119670;
	b=xIGUrJY6mM5T4MCyU0s0mVIgxMWO2JyXA9B779Lw5m+CmO94vkv6s6grcSo2fBWFRzar
	 tvauD6j4dSAGJfN+maosLV2Mim1vBdJtWY3YfEFhju4vkoXSEdkG7cFUViBm21AHwpBIg
	 cO/eyc/7jJsQTZbs6UXwYgxieTQnAiOVfmVzgNGDc57vUagIA1b0SnfcNh+7m+2hVQYuv
	 Nsve5ypb6v05cmQH+vKQqNWif8QsXUE8MEe9R3fpZ63lHBzjstfRxajF/YPjdOR8m0vzw
	 lz8/By5Bgp4uHY6JPQJnvvzQoeAUXn28JICrQ6/88mm6uN7VbctY2kqd4RsrIDe4kcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6kjVVH4CXFNMB83wIRxGOYDDdXosBo+0MV/aq4B/O0Q=;
	b=A//6gfK5/BiEceAJd65zdUsPVW5Bav0PJ8/V6LznILh06mpvOWs4wb2wu/HsLm0y0dY4
	 r1bXn87HESZN8kUExbGTOTQ08C2XGfMwmm4jkuo0W/MUdKNImcBP91KaU/KguO12BplCQ
	 6UFLkHhkEvnqMiriQhxm15VBBC0qAeuKcoC7tck3XzeKi7qEDdrj4z4M2y8oO0ndLZKUb
	 0wLYFXiKkxy0hE5dVgmcp+jvRsmxg4FxEJkdED4InkXmzog+AmXnDQTLQttlZ39Zu1NlD
	 Yipn/D5sEvt8c5o8Oxtsza1RI0WOEDloPkWZrO2xeARXFjz5FgtW4c2SIwJKx6mJO/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8aE8LRm;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F987606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 13:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F987606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l8aE8LRm
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2078946f8f.1
        for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 05:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119668; x=1798724468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6kjVVH4CXFNMB83wIRxGOYDDdXosBo+0MV/aq4B/O0Q=;
        b=l8aE8LRmBQY6RwmFcffvja5O5PPXWZfk29rP2Mo/JiC1wNtIsC0W3MCMhwytZCAarh
         aAh1/cR61kOM894U9j+5PevvL/ODzbCN9do6326zuBdbLc1sHllOb1DRL+a+QWugbI5a
         TuuoSAohOlmHqbjLm16PLY3Oh/JxbFpcWuINlPBxnT5AiMJE+piFtolbGnwRf0vKa/q2
         phGDrNwxdxH8/gHyseWp6UC4mVk0z0HUOTSKwocFOwQTdgFdzWH6hO+PBS1D743bgNQ5
         BKv/7eo+Hb9Z0ZVvf8/bZFgefS5E3Jx4fvLcufHhah28aMP5X1jWUgXsrJHiCFibonuK
         HlJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119668; x=1798724468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6kjVVH4CXFNMB83wIRxGOYDDdXosBo+0MV/aq4B/O0Q=;
        b=roIQoUxVOUteadsGlX8+fBSkVPQEUgkitPB0w4u6+at4S8SwpPWDmhSNoIMuT5XGKv
         yqRB5i5/k9OKWuhe8B1+XoH5aOWoyqSfC37aAxR62lGgIV+2hq4QyGukETGEQlCsHHQD
         8FHg6u/lgZE4UVL11FANCB5DizmJh8s8O6VPk01c3TkbZHH6uEc6iAk7W9iRiT3XCGtb
         DGQ6YuR4/cWvcrNbqmZW7ypvDU9e+2uZmQi/qxxTXB9N6I7wK29YDZZ9Y+3uY++PASaC
         ISbDUvVseCVhsUB5JpvasDFRkD+0+X5wE7xTS7z2k5KBOLkQPD2DJW1HwxeKQQtX78Bf
         JSsQ==
X-Gm-Message-State: AB4q+uG/pS0bxtlYVOsYXes+0vSygn6qRgkM9DiYy1K3hdd0T1AHDcu8
	0G4lIiRp622121Is8O+fUlZKpdFQ+sOEIB2aBcjqlZZw9POT9ln3obVZsPOwtUEY
X-Gm-Gg: AZFdTZd19SgUmnGeIelxrCLjHHSigtDX6Bm15kRJlM4E5eHXBXgEOTjy8GTrZDxyDFs
	WH37te1WhoISMgRQ7cpQwxF7HWND8LLj7yl0sm68Lafrs6mby9qZOJJ1LYI8k3UAJOLmLgEq6nG
	aIXtGqhOQ1WOFNAO4GaGydXUrYNr1CMvG/tAAnPMjf0g5HtFm4WFJezaIQg7+BTho1t0D0S0/9L
	2R9HPMbXfy9P7ZPG3x+WqoeVpQSMcP2wiKjSzGRMMqGKoPiBAFBKgQsjawBytXypEtFECPIS/qM
	tgzdKNWjL+LXemmXNXlGQDqdCFlg6w+Vy0bZW0b1VC7l7d7OajAc/qbdBAt6J5c5SnoWUKQk1H1
	Zsz5tNIpeOfJsJ7nPCrwbfEKPzdLQE7S3FI3K5Ey6KWDoynMk1ty+jLxC7LG0vlYuAX/3/J3gqO
	RJWI/bsvMk6uMrIw08mp6mX2wLyl4I+dQOc/fkPn/KxpgQackRSdMGy5+5mObtq347dsLOCy2vc
	swWqf5pBAKcmzjS/gdEz1K4S4cDpObHtM3JFVQdnzo5ApJsxw1Uk5becFqtWc8fVv4pJDoJm17v
	OgVPUvHRsAPmtoQQT7HQMOedEszMObK5UU/l45lj1ezcTfEryr7hEYisd6/AAsfwp83Gx1/AOTD
	xmHJRkBN5eiw2Zm18ftT8eH7511jN0Mwa9A==
X-Received: by 2002:a5d:5f86:0:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4eff7c2179fmr18503219f8f.20.1798119667773;
        Thu, 24 Dec 2026 05:41:07 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm30234440f8f.25.2026.12.24.05.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:41:07 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 3/3] hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/read
Date: Thu, 24 Dec 2026 13:41:06 +0000
Message-ID: <20261224134106.20941-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219033939.4045643-4-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net> <20261219033939.4045643-4-linux@roeck-us.net>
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

Hi Guenter,

I tested this on real hardware (x86, no devicetree), comparing hwmon-next
at cc85799248 with and without this patch, using the same config.

The with_info devices were k10temp, 2x nvme, 2x jc42, nzxt-smart2,
nzxt-kraken3, the RTL8125 PHY (r8169) and a hidpp battery (power_supply).
All attributes, permissions, labels and limits are identical, there are no
unexpected pec attributes, and there are no new hwmon messages in the
kernel log.

None of these drivers set HWMON_C_PEC, so this only covers regressions,
not PEC or thermal zone registration.

Tested-by: Darren Horrocks <killallthehumans@gmail.com>

Thanks,
Darren
