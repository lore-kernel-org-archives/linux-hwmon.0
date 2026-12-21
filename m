Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896731;
	b=zCkmsOo4vM6T1wnrYZJd1n44oQc5g7VUQU/aiRhqcBnSUvsReQyQXKnF4VGpenegHrVJ
	 3OkNqqYXWFrUitd/e00+JoDxvZQ3SVOTdFUce5N/DBkc2sg8vwBhmAgJnD6dClRnKYbCD
	 SPP+cADBYwn+nHZb+lMDykdL1NkCTi1xLPaIaoYE4/RfcHIJfEfpTnShN0YqIvawEcFxz
	 WXBO1hd4IbHDS0GIaABfUkfaTN/9S+VLK8fssLjyZhiVmk+lZWaUvWvoIY44f5SqQWQdX
	 RIeKaG/lDYebRP8Kuu9IxjWBchY200cIg9qvIcAWN/eM04C92B50pkbrClLL+HeHRKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
	b=JxTFNsaDrM4UQEX4M//vD7Kg+/nhycaG1BRHaa3eHyd8h8DAb+YDQ+g/lrvqQ963ctQA
	 T8DfAQYuiE5r67oEY88V87/vI1kJPUqY1lt5uhc7IdN0FDVEw2PjHvyTCFp1lCg0wpZ37
	 tzaRYV6lP3lwhwA649lcKblUuCAnlfsrY2cC88cfNS3X/IYka6t/LOHGs2xbljK883VHw
	 LclruaKlte6YSPy1ffl/YFCjDPZ3vvyiTEsaAQvLdjeH2lOEqvI972VpM4Jf7/2/N9mJe
	 EvLJyzQiWOZIs0gYmqPv/JTG74gtxRUkOzmXTA0v/EHmmTbrCY802ijC6ShSombDvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4D6606A339
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 23:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4D6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-586bb7835deso79683b6e.3
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 15:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896729; x=1798501529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=Jo4OQn3r4e85uuRJOzM3udEX4F5r13MzMgOvHuGzfyMRPd4Q94PsH4ijS5eofricst
         YwizVLCFt0q21Prgeejx2xWh/9YJ+gBnKhbZ26t8suOcFsyueNx1Um6Z6gy2t+IyxHvV
         Dxrifg7Uiw2udmlShK3OSx95qT+lWdi4LuW+8Ij0hxzw/10lAmhfTrVyG0zZjClMH71y
         FyXM1LGDBbvpvyScxrS984EGS64VWYAkLJMXrX3BLvBmkPi0n5cVEOQtj9C/qwQo3AAN
         u4SL8qcbk/VqkLYrKarVOEcZcIFjK2ZElFSPwm8ql5I6lh/1oWSDHGYfoAbMAsUZ6xom
         qI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896729; x=1798501529;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=2gVf7i1eGaD+aAxchapN44tKdFiU7TcQNuHIPO3ol+lOhiwe6oqiC7L9dQJ3i1G+pm
         lKAw+8O+HlEXhLRKgFhJNGkLR+oEwQ+n6ncPu186iMn5jxOk9Mcs5fnIGME4mpGFROjV
         PNq67nJyrPAgr8f2q7Q5zfTDk/g3E3XXSPTt2sWM/+8SywjiYhyP235/BE7hf3alJ8/o
         sJ0GrrWiBBC5y0/HvBV0KjBBjadWejfGHbLyWweTQJOW0bHICkV23AITJyc1+gHX8v2J
         vg+uu44MKR0EYjeSMVOAk1vrNgvvJu5IAxzmtzwmyWgS2+W7KSvyxuIBy8UCdCyPx0hp
         PoTA==
X-Forwarded-Encrypted: i=1; AL+hErFa79ZGlMQ8WXcSZ4OssOBCiqvp8uxaxQb4vv1+XwWgvHgEW6NiQ6r/tXnZ69XJgbW5NyUrM3Z4a6p+4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHr3JgWut9k8r8ruBSxGmpqjJVjjARgum+N1Z6I0uRfGyOk+v5B
	flRKPJzfFR84Ra0Ul7w1wHCpIsxk8d6eXH0JFL6bCro9vZFACjdnI/Vf
X-Gm-Gg: AZFdTZegsKBCDikg1270j1V9tULSFDpTsWwA/+3n0JLcBHh+3Y3Wy3T1CjPvxtTJzMT
	xrdbI/2QKAkxS0km3K16GpMcRyL0bUM5WXqIiWDj/eMBH00NE+k0NQoKzaq8W5oWOCdVmtU+y0q
	cTDqOKm2vLRdigPMIysFYn/DQT/rWbdGjoQX/ZztXE+b+Ppnwca2s1A6H+silhpGA6UGzSY1SqE
	u9mQds2AI5s9SC/eoxSSgCGd+vj10OLuvY65WZK/kyizBWXj/5nj1nq9yZpur5PtyKzEVdnselI
	/RFH7P4XAOIScUiqLXaao5UPEnW1qQh030eODrg12PhrhwZx+9nHLt7HfUzkqAyYMW/SvAX8cSS
	uMbMkur3jmYMACcRdsSx5F08bViG+wGrURhGGUqQbi2qmQ8ah7GFtZMLljH74D3kx50+gjyUMLo
	9VOz2pDX7J8dRqctMJcjExYYht8ID4T0ODiUaEn0HmEiGQVx/21o/N/C4wY2mf/mg6aKl2fnYnV
	oJX7v1U9HLJngu1xogubbTl0LGDkypdDuDHb3XNI1BqR+bk4CnDpaqSFIwfgqP9A7b4A9pUHDTo
	yuE57yBbwY/JXNb2ioPMrMIv/U7zdM3ZniDjAc6XTL7g1CcOkXizWJcRdH7JSpQzqt76SMAo5YH
	YnoYM5AN6x3cIdDk4M8RgxoRC52ohBh+ZRPsm51o=
X-Received: by 2002:a05:6808:508b:b0:57e:911b:93eb with SMTP id 5614622812f47-5899d8b08f5mr305143b6e.11.1797896729509;
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm5868087b6e.11.2026.12.21.15.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:19 +0000
Message-ID: <20261221234519.1011638-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aygxkxYo7yHzhtlZ@analog.com>
References: <20261220170019.3834498-1-bailuyao1997@gmail.com> <aygxkxYo7yHzhtlZ@analog.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 08:52:36PM +0100, Alvin Šipraga wrote:
> Just use devm_regulator_get_enable() and convert gotos to return ret?

Yes, that is better, thanks. It also gets the teardown order right (vdd
goes off after the reset line is asserted again) and covers the two
cases where nothing disables vdd today: unbind, and a failure in the
driver core after the probe has returned 0. vdd is only used in the
probe function, so the pointer in struct wsa883x_priv can go as well.

I reran the fault-injection test with that change: no failed probe
leaves vdd enabled, and its use count is back to 0 after unbind.

I will send this as v2.

Thanks,
Luyao
